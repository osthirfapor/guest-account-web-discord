package studio.guild.preview;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.os.Build;
import com.chaquo.python.PyObject;
import com.chaquo.python.Python;
import com.chaquo.python.android.AndroidPlatform;
import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.io.UnsupportedEncodingException;
import java.lang.reflect.InvocationTargetException;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLConnection;
import java.net.URLEncoder;
import java.security.InvalidKeyException;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.SignatureException;
import java.security.UnrecoverableKeyException;
import java.security.cert.CertificateException;
import java.text.SimpleDateFormat;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.TimeZone;
import java.util.UUID;
import kotlin.jvm.functions.Function1;
import o.a1;
import o.a5;
import o.a6;
import o.b5;
import o.b6;
import o.c5;
import o.d5;
import o.e5;
import o.e6;
import o.f5;
import o.g;
import o.g5;
import o.h4;
import o.h5;
import o.i4;
import o.i5;
import o.j4;
import o.j5;
import o.k;
import o.k5;
import o.l;
import o.l4;
import o.l5;
import o.m5;
import o.m6;
import o.n5;
import o.o5;
import o.p5;
import o.q5;
import o.q6;
import o.r5;
import o.s4;
import o.s5;
import o.t5;
import o.u4;
import o.u5;
import o.v4;
import o.v5;
import o.w;
import o.w0;
import o.w4;
import o.w5;
import o.x4;
import o.x5;
import o.y4;
import o.y5;
import o.z4;
import o.z5;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class SecureRuntime {
    public static final SecureRuntime INSTANCE = new SecureRuntime();
    private static volatile String bootedReleaseId;
    private static volatile String lastBootDetail;
    private static volatile long lastConfigSyncMs;
    private static volatile JSONArray lastDependencyErrors;
    private static volatile String lastError;
    private static volatile int lastTamperMask;
    private static final Object lock;

    static {
        System.loadLibrary("render_core");
        bootedReleaseId = "";
        lock = new Object();
    }

    private SecureRuntime() {
    }

    public static final String appTitle(Context context) {
        a1.g("ctx", context);
        return a1.j(context).a;
    }

    public static /* synthetic */ b6 attestAndSync$default(SecureRuntime secureRuntime, Context context, boolean z, boolean z2, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        if ((i & 4) != 0) {
            z2 = false;
        }
        return secureRuntime.attestAndSync(context, z, z2);
    }

    public static /* synthetic */ JSONObject call$default(SecureRuntime secureRuntime, Context context, String str, JSONObject jSONObject, int i, Object obj) {
        if ((i & 4) != 0) {
            jSONObject = new JSONObject();
        }
        return secureRuntime.call(context, str, jSONObject);
    }

    public static final boolean checkIntegrity(Context context) {
        int iNativeCheckSelf;
        a1.g("ctx", context);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        try {
            iNativeCheckSelf = nativeCheckSelf(context);
        } catch (Throwable unused) {
            iNativeCheckSelf = 32;
        }
        lastTamperMask = iNativeCheckSelf;
        return iNativeCheckSelf == 0;
    }

    public static final void clearAllSessionData(Context context) {
        a1.g("ctx", context);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        SecureSessionStore.clearSession(context);
        SecureSessionStore.clearSessionKey(context);
        HardwareIdentity.clearKeys();
        bootedReleaseId = "";
    }

    private final r5 directKeyServerRequest(String str, String str2, Map<String, String> map, Map<String, String> map2) throws IllegalAccessException, IOException, InvocationTargetException {
        InputStream errorStream;
        String strK;
        URLConnection uRLConnectionOpenConnection = new URL(str2).openConnection();
        a1.e("null cannot be cast to non-null type java.net.HttpURLConnection", uRLConnectionOpenConnection);
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        String upperCase = str.toUpperCase(Locale.ROOT);
        a1.f("toUpperCase(...)", upperCase);
        httpURLConnection.setRequestMethod(upperCase);
        httpURLConnection.setInstanceFollowRedirects(false);
        httpURLConnection.setConnectTimeout(10000);
        httpURLConnection.setReadTimeout(12000);
        httpURLConnection.setUseCaches(false);
        httpURLConnection.setRequestProperty("Accept", "application/json");
        httpURLConnection.setRequestProperty("User-Agent", "GuildGlory-Android/2.0");
        for (Map.Entry<String, String> entry : map2.entrySet()) {
            httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
        }
        if (map != null) {
            String upperCase2 = str.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase2);
            if (!upperCase2.equals("GET")) {
                byte[] bytes = l.w(map.entrySet(), "&", null, null, new g(1), 30).getBytes(k.a);
                a1.f("getBytes(...)", bytes);
                httpURLConnection.setDoOutput(true);
                httpURLConnection.setRequestProperty("Content-Type", "application/x-www-form-urlencoded; charset=utf-8");
                httpURLConnection.setFixedLengthStreamingMode(bytes.length);
                OutputStream outputStream = httpURLConnection.getOutputStream();
                try {
                    outputStream.write(bytes);
                    a1.h(outputStream, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        a1.h(outputStream, th);
                        throw th2;
                    }
                }
            }
        }
        try {
            int responseCode = httpURLConnection.getResponseCode();
            if ((200 <= responseCode && responseCode < 300) || (errorStream = httpURLConnection.getErrorStream()) == null) {
                errorStream = httpURLConnection.getInputStream();
            }
            if (errorStream != null) {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(errorStream, k.a));
                try {
                    strK = a1.k(bufferedReader);
                    a1.h(bufferedReader, null);
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        a1.h(bufferedReader, th3);
                        throw th4;
                    }
                }
            } else {
                strK = "";
            }
            r5 r5Var = new r5(responseCode, strK);
            httpURLConnection.disconnect();
            return r5Var;
        } catch (Throwable th5) {
            httpURLConnection.disconnect();
            throw th5;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ r5 directKeyServerRequest$default(SecureRuntime secureRuntime, String str, String str2, Map map, Map map2, int i, Object obj) {
        if ((i & 4) != 0) {
            map = null;
        }
        if ((i & 8) != 0) {
            map2 = w.a;
        }
        return secureRuntime.directKeyServerRequest(str, str2, map, map2);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final CharSequence directKeyServerRequest$lambda$2$lambda$0(Map.Entry entry) throws UnsupportedEncodingException {
        a1.g("<destruct>", entry);
        String str = (String) entry.getKey();
        String str2 = (String) entry.getValue();
        return URLEncoder.encode(str, "UTF-8") + "=" + URLEncoder.encode(str2, "UTF-8");
    }

    public static final String engineVersion(Context context) {
        a1.g("ctx", context);
        return a1.j(context).b;
    }

    public static /* synthetic */ m5 ensureBooted$default(SecureRuntime secureRuntime, Context context, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return secureRuntime.ensureBooted(context, z);
    }

    public static final String getKeyUrl(Context context) {
        a1.g("ctx", context);
        return a1.j(context).g;
    }

    public static final String howToGetKeyUrl(Context context) {
        a1.g("ctx", context);
        return a1.j(context).h;
    }

    public static final String howToUseAppUrl(Context context) {
        a1.g("ctx", context);
        return a1.j(context).i;
    }

    public static final boolean isAppExpired(Context context) {
        a1.g("ctx", context);
        return a1.j(context).e;
    }

    public static final boolean isHardwareTamperClean(Context context) {
        a1.g("ctx", context);
        return checkIntegrity(context);
    }

    public static final boolean isHostBlocked(Context context, String str) {
        a1.g("ctx", context);
        a1.g("hostOrUrl", str);
        String lowerCase = e6.F(str).toString().toLowerCase(Locale.ROOT);
        a1.f("toLowerCase(...)", lowerCase);
        String strC = e6.C(e6.D(e6.D(e6.C(e6.C(lowerCase, "https://"), "http://"), "/"), ":"), "www.");
        if (strC.length() == 0) {
            return false;
        }
        List<String> list = a1.j(context).p;
        if (list != null && list.isEmpty()) {
            return false;
        }
        for (String str2 : list) {
            if (!strC.equals(str2)) {
                String str3 = "." + str2;
                a1.g("suffix", str3);
                if (strC.endsWith(str3)) {
                }
            }
            return true;
        }
        return false;
    }

    public static final boolean isPerIdDeviceBindingEnabled(Context context) {
        a1.g("ctx", context);
        return true;
    }

    public static /* synthetic */ String manifestPublicKey$default(SecureRuntime secureRuntime, Context context, int i, Object obj) {
        if ((i & 1) != 0) {
            context = null;
        }
        return secureRuntime.manifestPublicKey(context);
    }

    public static final int minAppVersionCode(Context context) {
        a1.g("ctx", context);
        return a1.j(context).c;
    }

    public static final native int nativeCheckSelf(Context context);

    public static final native String nativeGetBootstrapUrl();

    public static final native String nativeGetManifestPubKey();

    public static final native String nativeGetPinnedCertDigest();

    private final long parseIsoTimeMs(String str) {
        long time = 0;
        if (e6.z(str)) {
            return 0L;
        }
        try {
            try {
                return Instant.parse(str).toEpochMilli();
            } catch (Throwable unused) {
                SimpleDateFormat simpleDateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'", Locale.US);
                simpleDateFormat.setTimeZone(TimeZone.getTimeZone("UTC"));
                Date date = simpleDateFormat.parse(str);
                if (date != null) {
                    time = date.getTime();
                }
                return time;
            }
        } catch (Throwable unused2) {
            return time;
        }
    }

    private final r5 rawHttpRequest(String str, String str2, byte[] bArr, Map<String, String> map) throws IllegalAccessException, IOException, InvocationTargetException {
        InputStream errorStream;
        String strK;
        URLConnection uRLConnectionOpenConnection = new URL(baseUrl() + str2).openConnection();
        a1.e("null cannot be cast to non-null type java.net.HttpURLConnection", uRLConnectionOpenConnection);
        HttpURLConnection httpURLConnection = (HttpURLConnection) uRLConnectionOpenConnection;
        String upperCase = str.toUpperCase(Locale.ROOT);
        a1.f("toUpperCase(...)", upperCase);
        httpURLConnection.setRequestMethod(upperCase);
        httpURLConnection.setInstanceFollowRedirects(false);
        httpURLConnection.setConnectTimeout(15000);
        httpURLConnection.setReadTimeout(25000);
        httpURLConnection.setUseCaches(false);
        httpURLConnection.setRequestProperty("Accept", "application/json");
        httpURLConnection.setRequestProperty("User-Agent", "GuildGlory-Android/2.0");
        for (Map.Entry<String, String> entry : map.entrySet()) {
            httpURLConnection.setRequestProperty(entry.getKey(), entry.getValue());
        }
        if (bArr != null) {
            String upperCase2 = str.toUpperCase(Locale.ROOT);
            a1.f("toUpperCase(...)", upperCase2);
            if (!upperCase2.equals("GET")) {
                httpURLConnection.setDoOutput(true);
                httpURLConnection.setRequestProperty("Content-Type", "application/json; charset=utf-8");
                httpURLConnection.setFixedLengthStreamingMode(bArr.length);
                OutputStream outputStream = httpURLConnection.getOutputStream();
                try {
                    outputStream.write(bArr);
                    a1.h(outputStream, null);
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        a1.h(outputStream, th);
                        throw th2;
                    }
                }
            }
        }
        try {
            int responseCode = httpURLConnection.getResponseCode();
            if ((200 <= responseCode && responseCode < 300) || (errorStream = httpURLConnection.getErrorStream()) == null) {
                errorStream = httpURLConnection.getInputStream();
            }
            if (errorStream != null) {
                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(errorStream, k.a));
                try {
                    strK = a1.k(bufferedReader);
                    a1.h(bufferedReader, null);
                } catch (Throwable th3) {
                    try {
                        throw th3;
                    } catch (Throwable th4) {
                        a1.h(bufferedReader, th3);
                        throw th4;
                    }
                }
            } else {
                strK = "";
            }
            r5 r5Var = new r5(responseCode, strK);
            httpURLConnection.disconnect();
            return r5Var;
        } catch (Throwable th5) {
            httpURLConnection.disconnect();
            throw th5;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ r5 rawHttpRequest$default(SecureRuntime secureRuntime, String str, String str2, byte[] bArr, Map map, int i, Object obj) {
        if ((i & 8) != 0) {
            map = w.a;
        }
        return secureRuntime.rawHttpRequest(str, str2, bArr, map);
    }

    public static final void reportTamperFromPython(Context context, String str, String str2) {
        JSONObject jSONObjectPut;
        a1.g("ctx", context);
        a1.g("reason", str);
        a1.g("detailsJson", str2);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        SecureSessionStore.SessionState sessionStateLoadSession = SecureSessionStore.loadSession(context);
        if (sessionStateLoadSession == null) {
            return;
        }
        try {
            if (HardwareIdentity.hasActiveKeys()) {
                try {
                    jSONObjectPut = new JSONObject(str2);
                } catch (Throwable unused) {
                    jSONObjectPut = new JSONObject().put("raw", e6.E(240, str2));
                }
                SecureRuntime secureRuntime = INSTANCE;
                JSONObject jSONObject = new JSONObject();
                jSONObject.put("reason", e6.E(150, str));
                jSONObject.put("severity", "critical");
                jSONObject.put("deviceFingerprint", HardwareIdentity.computeHardwareFingerprint(context));
                jSONObject.put("androidIdSoft", HardwareIdentity.getAndroidIdSoft(context));
                jSONObject.put("details", jSONObjectPut);
                secureRuntime.signedHttpRequest(sessionStateLoadSession, "POST", "/api/security/tamper/v2", jSONObject);
            }
        } catch (Throwable unused2) {
        }
    }

    private final r5 signedHttpRequest(SecureSessionStore.SessionState sessionState, String str, String str2, JSONObject jSONObject) throws NoSuchAlgorithmException, UnrecoverableKeyException, SignatureException, IOException, InvalidKeyException, KeyStoreException, CertificateException {
        byte[] bytes;
        String string;
        if (jSONObject == null || (string = jSONObject.toString()) == null) {
            bytes = new byte[0];
        } else {
            bytes = string.getBytes(k.a);
            a1.f("getBytes(...)", bytes);
        }
        long jCurrentTimeMillis = System.currentTimeMillis();
        String string2 = UUID.randomUUID().toString();
        a1.f("toString(...)", string2);
        String strSignCanonicalRequest = HardwareIdentity.INSTANCE.signCanonicalRequest(str, str2, jCurrentTimeMillis, string2, bytes);
        String upperCase = str.toUpperCase(Locale.ROOT);
        a1.f("toUpperCase(...)", upperCase);
        if (upperCase.equals("GET")) {
            bytes = null;
        }
        return rawHttpRequest(str, str2, bytes, h4.t(new j4("Authorization", "Bearer " + sessionState.getToken()), new j4("X-Device-Id", sessionState.getDeviceId()), new j4("X-Req-Ts", String.valueOf(jCurrentTimeMillis)), new j4("X-Req-Nonce", string2), new j4("X-Req-Sig", strSignCanonicalRequest)));
    }

    public static /* synthetic */ r5 signedHttpRequest$default(SecureRuntime secureRuntime, SecureSessionStore.SessionState sessionState, String str, String str2, JSONObject jSONObject, int i, Object obj) {
        if ((i & 8) != 0) {
            jSONObject = null;
        }
        return secureRuntime.signedHttpRequest(sessionState, str, str2, jSONObject);
    }

    public static final boolean syncDevicePolicyIfDue(Context context, boolean z) {
        a1.g("ctx", context);
        a1.j(context);
        return true;
    }

    public static /* synthetic */ boolean syncDevicePolicyIfDue$default(Context context, boolean z, int i, Object obj) {
        if ((i & 2) != 0) {
            z = false;
        }
        return syncDevicePolicyIfDue(context, z);
    }

    private final void syncSignedConfigInternal(Context context, SecureSessionStore.SessionState sessionState, boolean z) {
        String str;
        JSONObject jSONObjectA;
        if (!z) {
            try {
                str = !SecureSessionStore.hasFreshStaticLinks$default(context, 0L, 2, null) ? "/api/v2/config?include_links=1" : "/api/v2/config?include_links=0";
            } catch (Throwable unused) {
                return;
            }
        }
        r5 r5VarSignedHttpRequest$default = signedHttpRequest$default(this, sessionState, "GET", str, null, 8, null);
        if (r5VarSignedHttpRequest$default.a != 200 || (jSONObjectA = r5VarSignedHttpRequest$default.a()) == null) {
            return;
        }
        String strOptString = jSONObjectA.optString("configJson", "");
        String strOptString2 = jSONObjectA.optString("configSig", "");
        a1.d(strOptString);
        if (e6.z(strOptString)) {
            return;
        }
        a1.d(strOptString2);
        if (e6.z(strOptString2) || !a1.q(context, strOptString, strOptString2, nativeGetManifestPubKey())) {
            return;
        }
        lastConfigSyncMs = System.currentTimeMillis();
    }

    public static /* synthetic */ void syncSignedConfigInternal$default(SecureRuntime secureRuntime, Context context, SecureSessionStore.SessionState sessionState, boolean z, int i, Object obj) {
        if ((i & 4) != 0) {
            z = false;
        }
        secureRuntime.syncSignedConfigInternal(context, sessionState, z);
    }

    public static final String tgChannel(Context context) {
        a1.g("ctx", context);
        return tgChannelUrl(context);
    }

    public static final String tgChannelLabel(Context context) {
        a1.g("ctx", context);
        return a1.j(context).k;
    }

    public static final String tgChannelUrl(Context context) {
        a1.g("ctx", context);
        return a1.j(context).j;
    }

    public static final String tgContact1(Context context) {
        a1.g("ctx", context);
        return a1.j(context).l;
    }

    public static final String tgContact1Label(Context context) {
        a1.g("ctx", context);
        return a1.j(context).m;
    }

    public static final String tgContact2(Context context) {
        a1.g("ctx", context);
        return a1.j(context).n;
    }

    public static final String tgContact2Label(Context context) {
        a1.g("ctx", context);
        return a1.j(context).f0o;
    }

    public static final String updateRedirectUrl(Context context) {
        a1.g("ctx", context);
        return a1.j(context).f;
    }

    private final q5 verifyKeyWithKeyServerDirect(Context context, String str) {
        q5 n5Var;
        String string;
        String strOptString;
        String string2;
        String strOptString2;
        if (!checkIntegrity(context)) {
            return new o5("Security integrity violation", "tampered");
        }
        String string3 = e6.F(NativeVault.readKeyServerConfig(context, 0)).toString();
        String string4 = e6.F(NativeVault.readKeyServerConfig(context, 2)).toString();
        String string5 = e6.F(NativeVault.readKeyServerConfig(context, 3)).toString();
        String string6 = e6.F(NativeVault.readKeyServerConfig(context, 4)).toString();
        if (e6.z(string3) || e6.z(string4) || e6.z(string5) || e6.z(string6)) {
            return new o5("Security check failed", "native_tampered");
        }
        String strComputeStableDeviceId = HardwareIdentity.computeStableDeviceId(context);
        try {
            Map<String, String> mapT = h4.t(new j4("game", string5), new j4("user_key", str), new j4("serial", strComputeStableDeviceId));
            Map<String, String> mapSingletonMap = Collections.singletonMap(string6, string4);
            a1.f("singletonMap(...)", mapSingletonMap);
            r5 r5VarDirectKeyServerRequest = directKeyServerRequest("POST", string3, mapT, mapSingletonMap);
            JSONObject jSONObjectA = r5VarDirectKeyServerRequest.a();
            String str2 = "License key invalid or expired";
            String str3 = "";
            int i = r5VarDirectKeyServerRequest.a;
            if (jSONObjectA == null || 200 > i || i >= 300) {
                if (400 > i || i >= 500 || jSONObjectA == null) {
                    return new n5("Key server unavailable (HTTP " + i + ")");
                }
                String strOptString3 = jSONObjectA.optString("reason", "");
                if (e6.z(strOptString3)) {
                    String strOptString4 = jSONObjectA.optString("message", "");
                    if (!e6.z(strOptString4)) {
                        str2 = strOptString4;
                    }
                    strOptString3 = str2;
                }
                n5Var = new o5(strOptString3, "license_rejected");
            } else {
                if (jSONObjectA.optBoolean("status", false)) {
                    JSONObject jSONObjectOptJSONObject = jSONObjectA.optJSONObject("data");
                    if (jSONObjectOptJSONObject == null || (strOptString2 = jSONObjectOptJSONObject.optString("token", "")) == null || (string = e6.F(strOptString2).toString()) == null) {
                        string = "";
                    }
                    if (string.length() == 32 && NativeVault.verifyKeyToken(context, str, strComputeStableDeviceId, string)) {
                        if (jSONObjectOptJSONObject != null && (strOptString = jSONObjectOptJSONObject.optString("EXP", jSONObjectOptJSONObject.optString("exp", jSONObjectOptJSONObject.optString("expires_at", "")))) != null && (string2 = e6.F(strOptString).toString()) != null) {
                            str3 = string2;
                        }
                        if (str.length() > 6) {
                            String strE = e6.E(3, str);
                            int length = str.length();
                            String strSubstring = str.substring(length - (3 > length ? length : 3));
                            a1.f("substring(...)", strSubstring);
                            str = strE + "***" + strSubstring;
                        }
                        return new p5(str, str3);
                    }
                    return new o5("Server token validation failed", "token_mismatch");
                }
                String strOptString5 = jSONObjectA.optString("reason", "");
                if (e6.z(strOptString5)) {
                    String strOptString6 = jSONObjectA.optString("message", "");
                    if (!e6.z(strOptString6)) {
                        str2 = strOptString6;
                    }
                    strOptString5 = str2;
                }
                n5Var = new o5(strOptString5, "license_rejected");
            }
        } catch (Throwable th) {
            String message = th.getMessage();
            if (message == null) {
                message = "Key server network error";
            }
            n5Var = new n5(message);
        }
        return n5Var;
    }

    public static final String verifyLiveAccessBridgeJson(Context context) throws JSONException {
        a1.g("ctx", context);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("deviceId", HardwareIdentity.computeStableDeviceId(context));
        SecureRuntime secureRuntime = INSTANCE;
        jSONObject.put("appVersionCode", secureRuntime.getAppVersionCode(context));
        if (!checkIntegrity(context)) {
            String string = jSONObject.put("ok", false).put("tampered", true).put("error", secureRuntime.describeTamperMask(lastTamperMask)).toString();
            a1.f("toString(...)", string);
            return string;
        }
        String strLoadBanReason = SecureSessionStore.loadBanReason(context);
        if (strLoadBanReason != null && !e6.z(strLoadBanReason)) {
            String string2 = jSONObject.put("ok", false).put("banned", true).put("error", strLoadBanReason).toString();
            a1.f("toString(...)", string2);
            return string2;
        }
        String strLoadSessionKey = SecureSessionStore.loadSessionKey(context);
        if (e6.z(strLoadSessionKey)) {
            String string3 = jSONObject.put("ok", false).put("key_revoked", true).put("error", "Access key required").toString();
            a1.f("toString(...)", string3);
            return string3;
        }
        f5 f5VarCheckAppStatusDirect = secureRuntime.checkAppStatusDirect(context);
        if (f5VarCheckAppStatusDirect instanceof e5) {
            String string4 = jSONObject.put("ok", false).put("tampered", true).put("error", ((e5) f5VarCheckAppStatusDirect).b).toString();
            a1.f("toString(...)", string4);
            return string4;
        }
        if (f5VarCheckAppStatusDirect instanceof b5) {
            b5 b5Var = (b5) f5VarCheckAppStatusDirect;
            String string5 = jSONObject.put("ok", false).put("version_expired", true).put("update_redirect_url", b5Var.b).put("error", b5Var.c ? "App version expired" : "Update required").toString();
            a1.f("toString(...)", string5);
            return string5;
        }
        if (f5VarCheckAppStatusDirect instanceof c5) {
            String string6 = jSONObject.put("ok", false).put("network_error", true).put("error", ((c5) f5VarCheckAppStatusDirect).a).toString();
            a1.f("toString(...)", string6);
            return string6;
        }
        if (!(f5VarCheckAppStatusDirect instanceof d5)) {
            throw new i4();
        }
        q5 q5VarVerifyKeyWithKeyServerDirect = secureRuntime.verifyKeyWithKeyServerDirect(context, strLoadSessionKey);
        if (q5VarVerifyKeyWithKeyServerDirect instanceof p5) {
            String string7 = jSONObject.put("ok", true).put("cached", false).put("expiresAt", ((p5) q5VarVerifyKeyWithKeyServerDirect).b).toString();
            a1.d(string7);
            return string7;
        }
        if (q5VarVerifyKeyWithKeyServerDirect instanceof o5) {
            SecureSessionStore.clearSessionKey(context);
            String string8 = jSONObject.put("ok", false).put("key_revoked", true).put("error", ((o5) q5VarVerifyKeyWithKeyServerDirect).a).toString();
            a1.d(string8);
            return string8;
        }
        if (!(q5VarVerifyKeyWithKeyServerDirect instanceof n5)) {
            throw new i4();
        }
        String string9 = jSONObject.put("ok", false).put("network_error", true).put("error", ((n5) q5VarVerifyKeyWithKeyServerDirect).a).toString();
        a1.d(string9);
        return string9;
    }

    public static final boolean verifySessionBridge(Context context) {
        a1.g("ctx", context);
        try {
            return new JSONObject(verifyLiveAccessBridgeJson(context)).optBoolean("ok", false);
        } catch (Throwable unused) {
            return false;
        }
    }

    public final w5 activateLicense(Context context, String str) throws JSONException {
        String strComputeStableDeviceId;
        String token;
        a1.g("ctx", context);
        a1.g("licenseKey", str);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        String string = e6.F(str).toString();
        if (string.length() == 0) {
            return new u5("Please enter a license key.", "");
        }
        if (!checkIntegrity(context)) {
            return new u5("Security tamper detected: " + describeTamperMask(lastTamperMask), "tampered");
        }
        String strLoadBanReason = SecureSessionStore.loadBanReason(context);
        if (strLoadBanReason != null && !e6.z(strLoadBanReason)) {
            return new t5(strLoadBanReason);
        }
        b6 b6VarAttestAndSync$default = attestAndSync$default(this, context, false, false, 6, null);
        if (b6VarAttestAndSync$default instanceof x5) {
            return new t5(((x5) b6VarAttestAndSync$default).a);
        }
        if (b6VarAttestAndSync$default instanceof z5) {
            return new u5("Security tamper detected: " + ((z5) b6VarAttestAndSync$default).b, "tampered");
        }
        if (b6VarAttestAndSync$default instanceof a6) {
            a6 a6Var = (a6) b6VarAttestAndSync$default;
            return new v5(a6Var.a, a6Var.b, a6Var.c);
        }
        if (!(b6VarAttestAndSync$default instanceof a) && !(b6VarAttestAndSync$default instanceof y5)) {
            throw new i4();
        }
        f5 f5VarCheckAppStatusDirect = checkAppStatusDirect(context);
        if (f5VarCheckAppStatusDirect instanceof e5) {
            return new u5("Security tamper detected: " + ((e5) f5VarCheckAppStatusDirect).b, "tampered");
        }
        if (f5VarCheckAppStatusDirect instanceof b5) {
            b5 b5Var = (b5) f5VarCheckAppStatusDirect;
            return new v5(b5Var.a, b5Var.b, b5Var.c);
        }
        if (f5VarCheckAppStatusDirect instanceof c5) {
            return new u5(((c5) f5VarCheckAppStatusDirect).a, "network_error");
        }
        if (!(f5VarCheckAppStatusDirect instanceof d5)) {
            throw new i4();
        }
        q5 q5VarVerifyKeyWithKeyServerDirect = verifyKeyWithKeyServerDirect(context, string);
        if (!(q5VarVerifyKeyWithKeyServerDirect instanceof p5)) {
            if (q5VarVerifyKeyWithKeyServerDirect instanceof o5) {
                SecureSessionStore.clearSessionKey(context);
                o5 o5Var = (o5) q5VarVerifyKeyWithKeyServerDirect;
                return new u5(o5Var.a, o5Var.b);
            }
            if (q5VarVerifyKeyWithKeyServerDirect instanceof n5) {
                return new u5(((n5) q5VarVerifyKeyWithKeyServerDirect).a, "network_error");
            }
            throw new i4();
        }
        SecureSessionStore.SessionState sessionStateLoadSession = SecureSessionStore.loadSession(context);
        if (sessionStateLoadSession == null || (strComputeStableDeviceId = sessionStateLoadSession.getDeviceId()) == null) {
            strComputeStableDeviceId = HardwareIdentity.computeStableDeviceId(context);
        }
        if (sessionStateLoadSession == null || (token = sessionStateLoadSession.getToken()) == null) {
            token = "";
        }
        p5 p5Var = (p5) q5VarVerifyKeyWithKeyServerDirect;
        SecureSessionStore.saveSession(context, strComputeStableDeviceId, token, sessionStateLoadSession != null ? sessionStateLoadSession.getExpiresAtMs() : System.currentTimeMillis() + 3600000, true, p5Var.b);
        SecureSessionStore.saveSessionKey(context, string);
        return new s5(p5Var.a, p5Var.b);
    }

    /* JADX WARN: Code duplicated, block: B:150:0x0439 A[Catch: all -> 0x02fd, TryCatch #4 {all -> 0x02fd, blocks: (B:68:0x01e7, B:71:0x0205, B:74:0x0210, B:77:0x02b6, B:79:0x02bf, B:81:0x02f1, B:88:0x0302, B:93:0x030f, B:95:0x0341, B:98:0x0350, B:102:0x0362, B:105:0x036e, B:107:0x0377, B:110:0x0384, B:100:0x035c, B:96:0x0348, B:112:0x038d, B:116:0x039b, B:120:0x03b3, B:125:0x03c5, B:123:0x03bd, B:128:0x03d2, B:130:0x03d8, B:132:0x03e0, B:135:0x03e9, B:136:0x03f1, B:138:0x03f5, B:140:0x03fd, B:143:0x040d, B:142:0x0409, B:118:0x03a3, B:146:0x0418, B:148:0x041c, B:151:0x044e, B:150:0x0439), top: B:172:0x01e7, outer: #3 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:150:0x0439, please report this as an issue */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r16v0 */
    /* JADX WARN: Type inference failed for: r16v1 */
    /* JADX WARN: Type inference failed for: r16v4 */
    /* JADX WARN: Type inference failed for: r16v5 */
    /* JADX WARN: Type inference failed for: r16v6 */
    /* JADX WARN: Type inference failed for: r1v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v2 */
    /* JADX WARN: Type inference failed for: r1v28 */
    /* JADX WARN: Type inference failed for: r1v29 */
    /* JADX WARN: Type inference failed for: r6v1, types: [java.lang.String] */
    public final b6 attestAndSync(Context context, boolean z, boolean z2) {
        String str;
        ?? r16;
        b6 y5Var;
        String strOptString;
        String strOptString2;
        String strOptString3;
        String strUpdateRedirectUrl;
        String licenseExpiresAt;
        String strUpdateRedirectUrl2;
        String strOptString4;
        ?? r1 = "Server unreachable (";
        a1.g("ctx", context);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext == null) {
            applicationContext = context;
        }
        synchronized (lock) {
            if (!checkIntegrity(applicationContext)) {
                SecureRuntime secureRuntime = INSTANCE;
                String strDescribeTamperMask = secureRuntime.describeTamperMask(lastTamperMask);
                SecureSessionStore.SessionState sessionStateLoadSession = SecureSessionStore.loadSession(applicationContext);
                if (sessionStateLoadSession != null && HardwareIdentity.hasActiveKeys()) {
                    try {
                        JSONObject jSONObject = new JSONObject();
                        jSONObject.put("reason", strDescribeTamperMask);
                        jSONObject.put("severity", "critical");
                        jSONObject.put("deviceFingerprint", HardwareIdentity.computeHardwareFingerprint(applicationContext));
                        jSONObject.put("androidIdSoft", HardwareIdentity.getAndroidIdSoft(applicationContext));
                        secureRuntime.signedHttpRequest(sessionStateLoadSession, "POST", "/api/security/tamper/v2", jSONObject);
                    } catch (Throwable unused) {
                    }
                }
                return new z5(lastTamperMask, strDescribeTamperMask);
            }
            String strComputeHardwareFingerprint = HardwareIdentity.computeHardwareFingerprint(applicationContext);
            String androidIdSoft = HardwareIdentity.getAndroidIdSoft(applicationContext);
            SecureRuntime secureRuntime2 = INSTANCE;
            int appVersionCode = secureRuntime2.getAppVersionCode(applicationContext);
            SecureSessionStore.SessionState sessionStateLoadSession2 = SecureSessionStore.loadSession(applicationContext);
            if (z || sessionStateLoadSession2 == null || !HardwareIdentity.hasActiveKeys()) {
                str = "Server unreachable (";
                r16 = "Server unreachable (";
                r1 = 200;
            } else {
                r16 = 300000;
                if (sessionStateLoadSession2.getExpiresAtMs() - System.currentTimeMillis() > 300000) {
                    if (z2 || System.currentTimeMillis() - lastConfigSyncMs > 300000) {
                        syncSignedConfigInternal$default(secureRuntime2, applicationContext, sessionStateLoadSession2, false, 4, null);
                    }
                    l4 l4VarJ = a1.j(applicationContext);
                    int i = l4VarJ.c;
                    return appVersionCode < i ? new a6(i, l4VarJ.f, l4VarJ.e) : new a(sessionStateLoadSession2);
                }
                try {
                    JSONObject jSONObject2 = new JSONObject();
                    jSONObject2.put("deviceFingerprint", strComputeHardwareFingerprint);
                    jSONObject2.put("androidIdSoft", androidIdSoft);
                    jSONObject2.put("appVersionCode", appVersionCode);
                    r5 r5VarSignedHttpRequest = secureRuntime2.signedHttpRequest(sessionStateLoadSession2, "POST", "/api/v2/session/refresh", jSONObject2);
                    JSONObject jSONObjectA = r5VarSignedHttpRequest.a();
                    try {
                        if (r5VarSignedHttpRequest.a == 200 && jSONObjectA != null && jSONObjectA.optBoolean("ok", false)) {
                            String strOptString5 = jSONObjectA.optString("deviceId", sessionStateLoadSession2.getDeviceId());
                            a1.f("optString(...)", strOptString5);
                            String string = jSONObjectA.getString("token");
                            a1.f("getString(...)", string);
                            try {
                                String strOptString6 = jSONObjectA.optString("expiresAt", "");
                                a1.f("optString(...)", strOptString6);
                                SecureSessionStore.SessionState sessionState = new SecureSessionStore.SessionState(strOptString5, string, secureRuntime2.parseIsoTimeMs(strOptString6), sessionStateLoadSession2.getLicenseActive(), sessionStateLoadSession2.getLicenseExpiresAt());
                                SecureSessionStore.saveSession(applicationContext, sessionState.getDeviceId(), sessionState.getToken(), sessionState.getExpiresAtMs(), sessionState.getLicenseActive(), sessionState.getLicenseExpiresAt());
                                syncSignedConfigInternal$default(secureRuntime2, applicationContext, sessionState, false, 4, null);
                                a1.a(Integer.valueOf(jSONObjectA.optInt("minAppVersionCode", a1.j(applicationContext).c)), jSONObjectA.optString("updateRedirectUrl", ""), jSONObjectA.optString("getKeyUrl", ""));
                                l4 l4VarJ2 = a1.j(applicationContext);
                                int i2 = l4VarJ2.c;
                                return appVersionCode < i2 ? new a6(i2, l4VarJ2.f, l4VarJ2.e) : new a(sessionState);
                            } catch (Throwable unused2) {
                                str = "Server unreachable (";
                                r16 = "Server unreachable (";
                                r1 = 200;
                            }
                        } else {
                            str = "Server unreachable (";
                            r16 = "Server unreachable (";
                            r1 = 200;
                            if (r5VarSignedHttpRequest.a == 403) {
                                if (a1.b(jSONObjectA != null ? jSONObjectA.optString("error") : null, "device_banned")) {
                                    String strOptString7 = jSONObjectA.optString("reason", "Device permanently banned");
                                    SecureSessionStore.clearSession(applicationContext);
                                    a1.d(strOptString7);
                                    SecureSessionStore.saveBanMarker(applicationContext, strOptString7);
                                    return new x5(strOptString7);
                                }
                            }
                        }
                    } catch (Throwable unused3) {
                    }
                } catch (Throwable unused4) {
                    str = "Server unreachable (";
                    r16 = "Server unreachable (";
                    r1 = 200;
                }
            }
            try {
                SecureRuntime secureRuntime3 = INSTANCE;
                r5 r5VarRawHttpRequest$default = rawHttpRequest$default(secureRuntime3, "GET", "/api/v2/attest/challenge", null, null, 8, null);
                JSONObject jSONObjectA2 = r5VarRawHttpRequest$default.a();
                if (r5VarRawHttpRequest$default.a == r1 && jSONObjectA2 != null && jSONObjectA2.optBoolean("ok", false)) {
                    String string2 = jSONObjectA2.getString("challenge");
                    HardwareIdentity hardwareIdentity = HardwareIdentity.INSTANCE;
                    a1.d(string2);
                    w0 w0VarGenerateAttestedKeyPairs = hardwareIdentity.generateAttestedKeyPairs(string2);
                    JSONObject jSONObject3 = new JSONObject();
                    jSONObject3.put("challenge", string2);
                    jSONObject3.put("signChain", new JSONArray((Collection) w0VarGenerateAttestedKeyPairs.c));
                    jSONObject3.put("wrapChain", new JSONArray((Collection) w0VarGenerateAttestedKeyPairs.d));
                    jSONObject3.put("proofSignature", w0VarGenerateAttestedKeyPairs.e);
                    jSONObject3.put("appVersionCode", appVersionCode);
                    jSONObject3.put("deviceFingerprint", strComputeHardwareFingerprint);
                    jSONObject3.put("androidIdSoft", androidIdSoft);
                    jSONObject3.put("deviceModel", e6.F(Build.MANUFACTURER + " " + Build.MODEL).toString());
                    jSONObject3.put("sdkInt", Build.VERSION.SDK_INT);
                    String string3 = jSONObject3.toString();
                    a1.f("toString(...)", string3);
                    byte[] bytes = string3.getBytes(k.a);
                    a1.f("getBytes(...)", bytes);
                    r5 r5VarRawHttpRequest$default2 = rawHttpRequest$default(secureRuntime3, "POST", "/api/v2/attest", bytes, null, 8, null);
                    JSONObject jSONObjectA3 = r5VarRawHttpRequest$default2.a();
                    if (r5VarRawHttpRequest$default2.a != r1 || jSONObjectA3 == null || !jSONObjectA3.optBoolean("ok", false)) {
                        if (jSONObjectA3 == null || (strOptString2 = jSONObjectA3.optString("error", "attest_failed")) == null) {
                            strOptString2 = "attest_failed";
                        }
                        if (jSONObjectA3 == null || (strOptString3 = jSONObjectA3.optString("reason", strOptString2)) == null) {
                            strOptString3 = "HTTP " + r5VarRawHttpRequest$default2.a;
                        }
                        if ((jSONObjectA3 == null || !jSONObjectA3.optBoolean("banned", false)) && !strOptString2.equals("device_banned")) {
                            if (r5VarRawHttpRequest$default2.a != 426 && !strOptString2.equals("update_required") && !strOptString2.equals("app_expired")) {
                                y5Var = new y5(strOptString3, strOptString2);
                            }
                            int iOptInt = jSONObjectA3 != null ? jSONObjectA3.optInt("minAppVersionCode", 8) : 8;
                            if (jSONObjectA3 == null || (strUpdateRedirectUrl = jSONObjectA3.optString("updateUrl", updateRedirectUrl(applicationContext))) == null) {
                                strUpdateRedirectUrl = updateRedirectUrl(applicationContext);
                            }
                            return new a6(iOptInt, strUpdateRedirectUrl, strOptString2.equals("app_expired"));
                        }
                        SecureSessionStore.clearSession(applicationContext);
                        SecureSessionStore.saveBanMarker(applicationContext, strOptString3);
                        return new x5(strOptString3);
                    }
                    SecureSessionStore.clearBanMarker(applicationContext);
                    SecureSessionStore.SessionState sessionStateLoadSession3 = SecureSessionStore.loadSession(applicationContext);
                    String string4 = jSONObjectA3.getString("deviceId");
                    a1.f("getString(...)", string4);
                    String string5 = jSONObjectA3.getString("token");
                    a1.f("getString(...)", string5);
                    String strOptString8 = jSONObjectA3.optString("expiresAt", "");
                    a1.f("optString(...)", strOptString8);
                    long isoTimeMs = secureRuntime3.parseIsoTimeMs(strOptString8);
                    boolean z3 = sessionStateLoadSession3 != null && sessionStateLoadSession3.getLicenseActive();
                    if (sessionStateLoadSession3 == null || (licenseExpiresAt = sessionStateLoadSession3.getLicenseExpiresAt()) == null) {
                        licenseExpiresAt = "";
                    }
                    SecureSessionStore.SessionState sessionState2 = new SecureSessionStore.SessionState(string4, string5, isoTimeMs, z3, licenseExpiresAt);
                    SecureSessionStore.saveSession(applicationContext, sessionState2.getDeviceId(), sessionState2.getToken(), sessionState2.getExpiresAtMs(), sessionState2.getLicenseActive(), sessionState2.getLicenseExpiresAt());
                    syncSignedConfigInternal$default(secureRuntime3, applicationContext, sessionState2, false, 4, null);
                    JSONObject jSONObjectOptJSONObject = jSONObjectA3.optJSONObject("policy");
                    int iOptInt2 = jSONObjectOptJSONObject != null ? jSONObjectOptJSONObject.optInt("minAppVersionCode", 8) : a1.j(applicationContext).c;
                    if (jSONObjectOptJSONObject == null || (strUpdateRedirectUrl2 = jSONObjectOptJSONObject.optString("updateRedirectUrl", updateRedirectUrl(applicationContext))) == null) {
                        strUpdateRedirectUrl2 = updateRedirectUrl(applicationContext);
                    }
                    if (jSONObjectOptJSONObject == null || (strOptString4 = jSONObjectOptJSONObject.optString("getKeyUrl", "")) == null) {
                        strOptString4 = "";
                    }
                    a1.a(Integer.valueOf(iOptInt2), strUpdateRedirectUrl2, strOptString4);
                    if (appVersionCode < iOptInt2) {
                        return new a6(iOptInt2, strUpdateRedirectUrl2, a1.j(applicationContext).e);
                    }
                    y5Var = new a(sessionState2);
                    return y5Var;
                }
                if (jSONObjectA2 != null) {
                    strOptString = jSONObjectA2.optString("message", ((String) r16) + r5VarRawHttpRequest$default.a + ")");
                    if (strOptString == null) {
                        strOptString = str + r5VarRawHttpRequest$default.a + ")";
                    }
                } else {
                    strOptString = str + r5VarRawHttpRequest$default.a + ")";
                }
                return new y5(strOptString, "");
            } catch (Throwable th) {
                String message = th.getMessage();
                if (message == null) {
                    message = "Attestation failed";
                }
                y5Var = new y5(message, "");
            }
        }
    }

    public final String baseUrl() {
        CharSequence charSequenceSubSequence;
        String strNativeGetBootstrapUrl = nativeGetBootstrapUrl();
        char[] cArr = {'/'};
        a1.g("<this>", strNativeGetBootstrapUrl);
        int length = strNativeGetBootstrapUrl.length() - 1;
        if (length < 0) {
            charSequenceSubSequence = "";
            break;
        }
        while (true) {
            int i = length - 1;
            char cCharAt = strNativeGetBootstrapUrl.charAt(length);
            int i2 = 0;
            while (true) {
                if (i2 >= 1) {
                    i2 = -1;
                    break;
                }
                if (cCharAt == cArr[i2]) {
                    break;
                }
                i2++;
            }
            if (i2 < 0) {
                charSequenceSubSequence = strNativeGetBootstrapUrl.subSequence(0, length + 1);
                break;
            }
            if (i < 0) {
                charSequenceSubSequence = "";
                break;
            }
            length = i;
        }
        return charSequenceSubSequence.toString();
    }

    public final JSONObject call(Context context, String str, JSONObject jSONObject) throws JSONException {
        a1.g("ctx", context);
        a1.g("action", str);
        a1.g("params", jSONObject);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        if (!checkIntegrity(context)) {
            JSONObject jSONObjectPut = new JSONObject().put("ok", false).put("error", "Security check failed");
            a1.f("put(...)", jSONObjectPut);
            return jSONObjectPut;
        }
        if (e6.z(bootedReleaseId)) {
            ensureBooted(context, (Function1<? super String, q6>) null);
        }
        if (!Python.isStarted()) {
            Python.start(new AndroidPlatform(context));
        }
        String string = Python.getInstance().getModule("loader").callAttr("call_api", str, jSONObject.toString()).toString();
        a1.f("toString(...)", string);
        return new JSONObject(string);
    }

    public final f5 checkAppStatusDirect(Context context) {
        a1.g("ctx", context);
        Context applicationContext = context.getApplicationContext();
        Context context2 = applicationContext == null ? context : applicationContext;
        if (!checkIntegrity(context2)) {
            return new e5(lastTamperMask, describeTamperMask(lastTamperMask));
        }
        String string = e6.F(NativeVault.readKeyServerConfig(context2, 1)).toString();
        if (e6.z(string)) {
            return new e5(32, "native_vault_tampered");
        }
        try {
            r5 r5VarDirectKeyServerRequest$default = directKeyServerRequest$default(this, "GET", string, null, null, 12, null);
            JSONObject jSONObjectA = r5VarDirectKeyServerRequest$default.a();
            int i = r5VarDirectKeyServerRequest$default.a;
            if (200 <= i && i < 300 && jSONObjectA != null && (jSONObjectA.has("isExpired") || jSONObjectA.has("status"))) {
                String strOptString = jSONObjectA.optString("redirectUrl", "");
                a1.f("optString(...)", strOptString);
                String string2 = e6.F(strOptString).toString();
                if (e6.z(string2)) {
                    string2 = updateRedirectUrl(context2);
                }
                boolean zOptBoolean = jSONObjectA.optBoolean("isExpired", false);
                a1.g("redirectUrl", string2);
                l4 l4VarC = a1.c();
                String string3 = e6.F(string2).toString();
                if (!m6.v(string3, "http://") && !string3.startsWith("https://")) {
                    string3 = null;
                }
                if (string3 == null) {
                    string3 = l4VarC.f;
                }
                a1.b = l4.a(l4VarC, 0, zOptBoolean, string3, null, null, null, null, null, 65487);
                int appVersionCode = getAppVersionCode(context2);
                int iMinAppVersionCode = minAppVersionCode(context2);
                if (!zOptBoolean && appVersionCode >= iMinAppVersionCode) {
                    return new d5(string2);
                }
                return new b5(iMinAppVersionCode, string2, zOptBoolean);
            }
            return new c5("Key server status unavailable (HTTP " + r5VarDirectKeyServerRequest$default.a + ")");
        } catch (Throwable th) {
            String message = th.getMessage();
            if (message == null) {
                message = "App status network error";
            }
            return new c5(message);
        }
    }

    public final String describeTamperMask(int i) {
        ArrayList arrayList = new ArrayList();
        if ((i & 1) != 0) {
            arrayList.add("debugger_or_tracer");
        }
        if ((i & 2) != 0) {
            arrayList.add("hook_framework_or_frida");
        }
        if ((i & 4) != 0) {
            arrayList.add("package_mismatch");
        }
        if ((i & 8) != 0) {
            arrayList.add("signature_mismatch");
        }
        if ((i & 16) != 0) {
            arrayList.add("debuggable_flag");
        }
        if ((i & 32) != 0) {
            arrayList.add("native_prologue_hook");
        }
        return arrayList.isEmpty() ? "integrity_clean" : l.w(arrayList, ",", null, null, null, 62);
    }

    /* JADX WARN: Code duplicated, block: B:104:0x0250 A[Catch: all -> 0x0125, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:106:0x0258 A[Catch: all -> 0x0125, TRY_LEAVE, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:109:0x0273 A[Catch: all -> 0x0125, TRY_ENTER, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:111:0x0289 A[Catch: all -> 0x0125, TRY_LEAVE, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:114:0x0296 A[Catch: all -> 0x0125, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:117:0x02a0 A[Catch: all -> 0x0125, TRY_ENTER, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:121:0x02b8 A[Catch: all -> 0x0125, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:124:0x02ce  */
    /* JADX WARN: Code duplicated, block: B:127:0x02da  */
    /* JADX WARN: Code duplicated, block: B:131:0x02e6 A[Catch: all -> 0x0125, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:137:0x02f9 A[Catch: all -> 0x0125, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:140:0x030f  */
    /* JADX WARN: Code duplicated, block: B:143:0x031b  */
    /* JADX WARN: Code duplicated, block: B:147:0x0327 A[Catch: all -> 0x0125, TRY_ENTER, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:163:0x034f A[Catch: all -> 0x0125, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:167:0x0363 A[Catch: all -> 0x0125, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:92:0x01d1 A[Catch: all -> 0x0125, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:95:0x0212 A[Catch: all -> 0x0125, TRY_LEAVE, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Code duplicated, block: B:98:0x0226 A[Catch: all -> 0x0125, TRY_ENTER, TRY_LEAVE, TryCatch #1 {all -> 0x0125, blocks: (B:57:0x00e6, B:59:0x00fd, B:61:0x010f, B:71:0x013b, B:74:0x0148, B:77:0x0152, B:79:0x0160, B:81:0x0168, B:84:0x016f, B:87:0x018b, B:90:0x0195, B:92:0x01d1, B:93:0x01d9, B:95:0x0212, B:98:0x0226, B:102:0x0248, B:104:0x0250, B:106:0x0258, B:109:0x0273, B:111:0x0289, B:114:0x0296, B:117:0x02a0, B:101:0x0243, B:119:0x02ae, B:122:0x02c6, B:125:0x02d0, B:128:0x02dc, B:131:0x02e6, B:121:0x02b8, B:135:0x02ef, B:138:0x0307, B:141:0x0311, B:144:0x031d, B:147:0x0327, B:149:0x032d, B:152:0x0336, B:154:0x033a, B:158:0x0344, B:161:0x0349, B:163:0x034f, B:165:0x0357, B:168:0x0367, B:167:0x0363, B:137:0x02f9, B:64:0x0128, B:66:0x012d, B:99:0x023d), top: B:183:0x00e6, outer: #2, inners: #0 }] */
    /* JADX WARN: Instruction removed from duplicated block: B:121:0x02b8, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:137:0x02f9, please report this as an issue */
    public final m5 ensureBooted(Context context, boolean z) {
        m5 h5Var;
        SecureRuntime secureRuntime;
        SecureSessionStore.SessionState sessionState;
        JSONObject jSONObjectA;
        String strOptString;
        String strUpdateRedirectUrl;
        String strOptString2;
        String strOptString3;
        String string;
        r5 r5VarSignedHttpRequest;
        JSONObject jSONObjectA2;
        String strOptString4;
        String strOptString5;
        PyObject module;
        JSONObject jSONObject;
        JSONObject jSONObject2;
        String strOptString6;
        a1.g("ctx", context);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext == null) {
            applicationContext = context;
        }
        synchronized (lock) {
            if (!checkIntegrity(applicationContext)) {
                return new k5(lastTamperMask, INSTANCE.describeTamperMask(lastTamperMask));
            }
            if (e6.z(SecureSessionStore.loadSessionKey(applicationContext))) {
                return new i5("Active license required");
            }
            SecureRuntime secureRuntime2 = INSTANCE;
            f5 f5VarCheckAppStatusDirect = secureRuntime2.checkAppStatusDirect(applicationContext);
            if (f5VarCheckAppStatusDirect instanceof e5) {
                return new k5(((e5) f5VarCheckAppStatusDirect).a, ((e5) f5VarCheckAppStatusDirect).b);
            }
            if (f5VarCheckAppStatusDirect instanceof b5) {
                return new l5(((b5) f5VarCheckAppStatusDirect).a, ((b5) f5VarCheckAppStatusDirect).b, ((b5) f5VarCheckAppStatusDirect).c);
            }
            if (f5VarCheckAppStatusDirect instanceof c5) {
                return new h5(((c5) f5VarCheckAppStatusDirect).a);
            }
            if (!(f5VarCheckAppStatusDirect instanceof d5)) {
                throw new i4();
            }
            b6 b6VarAttestAndSync$default = attestAndSync$default(secureRuntime2, applicationContext, false, false, 6, null);
            if (b6VarAttestAndSync$default instanceof x5) {
                return new g5(((x5) b6VarAttestAndSync$default).a);
            }
            if (b6VarAttestAndSync$default instanceof a6) {
                return new l5(((a6) b6VarAttestAndSync$default).a, ((a6) b6VarAttestAndSync$default).b, ((a6) b6VarAttestAndSync$default).c);
            }
            if (b6VarAttestAndSync$default instanceof z5) {
                return new k5(((z5) b6VarAttestAndSync$default).a, ((z5) b6VarAttestAndSync$default).b);
            }
            if (b6VarAttestAndSync$default instanceof y5) {
                return new h5(((y5) b6VarAttestAndSync$default).a);
            }
            a1.e("null cannot be cast to non-null type studio.guild.preview.SecureRuntime.SessionOutcome.Active", b6VarAttestAndSync$default);
            SecureSessionStore.SessionState sessionState2 = ((a) b6VarAttestAndSync$default).a;
            try {
                r5 r5VarSignedHttpRequest$default = signedHttpRequest$default(secureRuntime2, sessionState2, "GET", "/api/v2/release/active", null, 8, null);
                if (r5VarSignedHttpRequest$default.a == 401) {
                    b6 b6VarAttestAndSync$default2 = attestAndSync$default(secureRuntime2, applicationContext, true, false, 4, null);
                    if (b6VarAttestAndSync$default2 instanceof a) {
                        sessionState = ((a) b6VarAttestAndSync$default2).a;
                        secureRuntime = secureRuntime2;
                        r5VarSignedHttpRequest$default = signedHttpRequest$default(secureRuntime2, sessionState, "GET", "/api/v2/release/active", null, 8, null);
                    } else {
                        secureRuntime = secureRuntime2;
                        if (b6VarAttestAndSync$default2 instanceof x5) {
                            return new g5(((x5) b6VarAttestAndSync$default2).a);
                        }
                    }
                    jSONObjectA = r5VarSignedHttpRequest$default.a();
                    if (r5VarSignedHttpRequest$default.a == 200 && jSONObjectA != null && jSONObjectA.optBoolean("ok", false)) {
                        string = jSONObjectA.getJSONObject("release").getString("id");
                        if (z && a1.b(bootedReleaseId, string)) {
                            return new j5(string);
                        }
                        JSONObject jSONObject3 = new JSONObject();
                        jSONObject3.put("releaseId", string);
                        r5VarSignedHttpRequest = secureRuntime.signedHttpRequest(sessionState, "POST", "/api/v2/release/package", jSONObject3);
                        jSONObjectA2 = r5VarSignedHttpRequest.a();
                        if (r5VarSignedHttpRequest.a == 200 && jSONObjectA2 != null && jSONObjectA2.optBoolean("ok", false)) {
                            String string2 = jSONObjectA2.getString("manifestJson");
                            String string3 = jSONObjectA2.getString("manifestSig");
                            a1.d(string2);
                            a1.d(string3);
                            String strNativeGetManifestPubKey = nativeGetManifestPubKey();
                            String string4 = jSONObjectA2.getString("wrappedDek");
                            a1.f("getString(...)", string4);
                            String string5 = jSONObjectA2.getString("packageBase64");
                            a1.f("getString(...)", string5);
                            s4 s4VarR = a1.r(string2, string3, strNativeGetManifestPubKey, string4, string5, secureRuntime.getAppVersionCode(applicationContext));
                            if (!Python.isStarted()) {
                                Python.start(new AndroidPlatform(applicationContext));
                            }
                            module = Python.getInstance().getModule("loader");
                            a1.f("getModule(...)", module);
                            String string6 = module.callAttr("boot_from_memory", s4VarR.c, applicationContext.getFilesDir().getAbsolutePath(), string2, string3).toString();
                            a1.f("toString(...)", string6);
                            jSONObject = new JSONObject(string6);
                            if (!jSONObject.optBoolean("ok", false)) {
                                String strOptString7 = jSONObject.optString("error", "Python RAM boot failed");
                                a1.f("optString(...)", strOptString7);
                                return new h5(strOptString7);
                            }
                            String string7 = module.callAttr("call_api", "verify_action_access", "{\"action\":\"boot_init\"}").toString();
                            a1.f("toString(...)", string7);
                            try {
                                jSONObject2 = new JSONObject(string7);
                            } catch (Throwable unused) {
                                jSONObject2 = new JSONObject();
                            }
                            if (jSONObject2.optBoolean("ok", false)) {
                                bootedReleaseId = string;
                                a1.d(string);
                                h5Var = new j5(string);
                                return h5Var;
                            }
                            if (jSONObject2.optBoolean("version_expired", false)) {
                                int iMinAppVersionCode = minAppVersionCode(applicationContext);
                                String strOptString8 = jSONObject2.optString("update_redirect_url", updateRedirectUrl(applicationContext));
                                a1.f("optString(...)", strOptString8);
                                return new l5(iMinAppVersionCode, strOptString8, true);
                            }
                            strOptString6 = jSONObject2.optString("auth_error", jSONObject2.optString("error", "Python verification failed"));
                            if (jSONObject2.optBoolean("key_revoked", false)) {
                                a1.d(strOptString6);
                                return new h5(strOptString6);
                            }
                            SecureSessionStore.clearSessionKey(applicationContext);
                            a1.d(strOptString6);
                            return new i5(strOptString6);
                        }
                        if (jSONObjectA2 != null || (strOptString4 = jSONObjectA2.optString("error", "package_fetch_failed")) == null) {
                            strOptString4 = "HTTP " + r5VarSignedHttpRequest.a;
                        }
                        if (a1.b(strOptString4, "device_banned")) {
                            return new h5(strOptString4);
                        }
                        if (jSONObjectA2 != null || (strOptString5 = jSONObjectA2.optString("reason", "Banned")) == null) {
                            strOptString5 = "Banned";
                        }
                        SecureSessionStore.saveBanMarker(applicationContext, strOptString5);
                        return new g5(strOptString5);
                    }
                    if (jSONObjectA != null || (strOptString = jSONObjectA.optString("error", "release_error")) == null) {
                        strOptString = "HTTP " + r5VarSignedHttpRequest$default.a;
                    }
                    if (a1.b(strOptString, "device_banned")) {
                        if (jSONObjectA != null || (strOptString3 = jSONObjectA.optString("reason", "Banned")) == null) {
                            strOptString3 = "Banned";
                        }
                        SecureSessionStore.saveBanMarker(applicationContext, strOptString3);
                        return new g5(strOptString3);
                    }
                    if (r5VarSignedHttpRequest$default.a != 426 && !a1.b(strOptString, "update_required")) {
                        if (jSONObjectA != null && (strOptString2 = jSONObjectA.optString("reason", strOptString)) != null) {
                            strOptString = strOptString2;
                        }
                        return new h5(strOptString);
                    }
                    int iOptInt = jSONObjectA != null ? jSONObjectA.optInt("minAppVersionCode", 8) : 8;
                    if (jSONObjectA != null || (strUpdateRedirectUrl = jSONObjectA.optString("updateUrl", updateRedirectUrl(applicationContext))) == null) {
                        strUpdateRedirectUrl = updateRedirectUrl(applicationContext);
                    }
                    return new l5(iOptInt, strUpdateRedirectUrl, false);
                }
                secureRuntime = secureRuntime2;
                sessionState = sessionState2;
                jSONObjectA = r5VarSignedHttpRequest$default.a();
                if (r5VarSignedHttpRequest$default.a == 200) {
                    string = jSONObjectA.getJSONObject("release").getString("id");
                    if (z) {
                    }
                    JSONObject jSONObject4 = new JSONObject();
                    jSONObject4.put("releaseId", string);
                    r5VarSignedHttpRequest = secureRuntime.signedHttpRequest(sessionState, "POST", "/api/v2/release/package", jSONObject4);
                    jSONObjectA2 = r5VarSignedHttpRequest.a();
                    if (r5VarSignedHttpRequest.a == 200) {
                        String string8 = jSONObjectA2.getString("manifestJson");
                        String string9 = jSONObjectA2.getString("manifestSig");
                        a1.d(string8);
                        a1.d(string9);
                        String strNativeGetManifestPubKey2 = nativeGetManifestPubKey();
                        String string10 = jSONObjectA2.getString("wrappedDek");
                        a1.f("getString(...)", string10);
                        String string11 = jSONObjectA2.getString("packageBase64");
                        a1.f("getString(...)", string11);
                        s4 s4VarR2 = a1.r(string8, string9, strNativeGetManifestPubKey2, string10, string11, secureRuntime.getAppVersionCode(applicationContext));
                        if (!Python.isStarted()) {
                            Python.start(new AndroidPlatform(applicationContext));
                        }
                        module = Python.getInstance().getModule("loader");
                        a1.f("getModule(...)", module);
                        String string12 = module.callAttr("boot_from_memory", s4VarR2.c, applicationContext.getFilesDir().getAbsolutePath(), string8, string9).toString();
                        a1.f("toString(...)", string12);
                        jSONObject = new JSONObject(string12);
                        if (!jSONObject.optBoolean("ok", false)) {
                            String strOptString9 = jSONObject.optString("error", "Python RAM boot failed");
                            a1.f("optString(...)", strOptString9);
                            return new h5(strOptString9);
                        }
                        String string13 = module.callAttr("call_api", "verify_action_access", "{\"action\":\"boot_init\"}").toString();
                        a1.f("toString(...)", string13);
                        jSONObject2 = new JSONObject(string13);
                        if (jSONObject2.optBoolean("ok", false)) {
                            if (jSONObject2.optBoolean("version_expired", false)) {
                                int iMinAppVersionCode2 = minAppVersionCode(applicationContext);
                                String strOptString10 = jSONObject2.optString("update_redirect_url", updateRedirectUrl(applicationContext));
                                a1.f("optString(...)", strOptString10);
                                return new l5(iMinAppVersionCode2, strOptString10, true);
                            }
                            strOptString6 = jSONObject2.optString("auth_error", jSONObject2.optString("error", "Python verification failed"));
                            if (jSONObject2.optBoolean("key_revoked", false)) {
                                a1.d(strOptString6);
                                return new h5(strOptString6);
                            }
                            SecureSessionStore.clearSessionKey(applicationContext);
                            a1.d(strOptString6);
                            return new i5(strOptString6);
                        }
                        bootedReleaseId = string;
                        a1.d(string);
                        h5Var = new j5(string);
                        return h5Var;
                    }
                    if (jSONObjectA2 != null) {
                        strOptString4 = "HTTP " + r5VarSignedHttpRequest.a;
                    } else {
                        strOptString4 = "HTTP " + r5VarSignedHttpRequest.a;
                    }
                    if (a1.b(strOptString4, "device_banned")) {
                        return new h5(strOptString4);
                    }
                    if (jSONObjectA2 != null) {
                        strOptString5 = "Banned";
                    } else {
                        strOptString5 = "Banned";
                    }
                    SecureSessionStore.saveBanMarker(applicationContext, strOptString5);
                    return new g5(strOptString5);
                }
                if (jSONObjectA != null) {
                    strOptString = "HTTP " + r5VarSignedHttpRequest$default.a;
                } else {
                    strOptString = "HTTP " + r5VarSignedHttpRequest$default.a;
                }
                if (a1.b(strOptString, "device_banned")) {
                    if (jSONObjectA != null) {
                        strOptString3 = "Banned";
                    } else {
                        strOptString3 = "Banned";
                    }
                    SecureSessionStore.saveBanMarker(applicationContext, strOptString3);
                    return new g5(strOptString3);
                }
                if (r5VarSignedHttpRequest$default.a != 426) {
                    if (jSONObjectA != null) {
                        strOptString = strOptString2;
                    }
                    return new h5(strOptString);
                }
                if (jSONObjectA != null) {
                }
                if (jSONObjectA != null) {
                    strUpdateRedirectUrl = updateRedirectUrl(applicationContext);
                } else {
                    strUpdateRedirectUrl = updateRedirectUrl(applicationContext);
                }
                return new l5(iOptInt, strUpdateRedirectUrl, false);
            } catch (Throwable th) {
                String message = th.getMessage();
                if (message == null) {
                    message = "Boot error";
                }
                h5Var = new h5(message);
            }
        }
    }

    public final String getActiveEngineVersion() {
        return bootedReleaseId;
    }

    public final int getAppVersionCode(Context context) {
        a1.g("ctx", context);
        try {
            int i = Build.VERSION.SDK_INT;
            PackageInfo packageInfo = i >= 33 ? context.getPackageManager().getPackageInfo(context.getPackageName(), PackageManager.PackageInfoFlags.of(0L)) : context.getPackageManager().getPackageInfo(context.getPackageName(), 0);
            return i >= 28 ? (int) packageInfo.getLongVersionCode() : packageInfo.versionCode;
        } catch (Throwable unused) {
            return 8;
        }
    }

    public final String getLastBootDetail() {
        return lastBootDetail;
    }

    public final JSONArray getLastDependencyErrors() {
        return lastDependencyErrors;
    }

    public final String getLastError() {
        return lastError;
    }

    public final JSONObject inspectLocalModules(Context context) {
        a1.g("ctx", context);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        try {
            if (!Python.isStarted()) {
                Python.start(new AndroidPlatform(context));
            }
            String string = Python.getInstance().getModule("loader").callAttr("inspect_pip_modules", new Object[0]).toString();
            a1.f("toString(...)", string);
            return new JSONObject(string);
        } catch (Throwable unused) {
            return null;
        }
    }

    public final String manifestPublicKey(Context context) {
        return nativeGetManifestPubKey();
    }

    public final JSONObject resetSession() throws JSONException {
        JSONObject jSONObjectPut;
        lastError = null;
        try {
            if (Python.isStarted()) {
                String string = Python.getInstance().getModule("loader").callAttr("reset_runtime", new Object[0]).toString();
                a1.f("toString(...)", string);
                jSONObjectPut = new JSONObject(string);
            } else {
                jSONObjectPut = new JSONObject().put("ok", true);
            }
            return jSONObjectPut;
        } catch (Throwable th) {
            JSONObject jSONObjectPut2 = new JSONObject().put("ok", false);
            String message = th.getMessage();
            if (message == null) {
                message = "Reset failed";
            }
            return jSONObjectPut2.put("error", message);
        }
    }

    public final void setLastBootDetail(String str) {
        lastBootDetail = str;
    }

    public final void setLastDependencyErrors(JSONArray jSONArray) {
        lastDependencyErrors = jSONArray;
    }

    public final void setLastError(String str) {
        lastError = str;
    }

    public final a5 verifyActionWithServer(Context context) {
        a1.g("ctx", context);
        Context applicationContext = context.getApplicationContext();
        if (applicationContext != null) {
            context = applicationContext;
        }
        if (!checkIntegrity(context)) {
            return new y4(lastTamperMask, describeTamperMask(lastTamperMask));
        }
        String strLoadBanReason = SecureSessionStore.loadBanReason(context);
        if (strLoadBanReason != null && !e6.z(strLoadBanReason)) {
            return new v4(strLoadBanReason);
        }
        String strLoadSessionKey = SecureSessionStore.loadSessionKey(context);
        if (e6.z(strLoadSessionKey)) {
            return new w4("Access key required for this session", "missing_session_key");
        }
        f5 f5VarCheckAppStatusDirect = checkAppStatusDirect(context);
        if (f5VarCheckAppStatusDirect instanceof e5) {
            e5 e5Var = (e5) f5VarCheckAppStatusDirect;
            return new y4(e5Var.a, e5Var.b);
        }
        if (f5VarCheckAppStatusDirect instanceof b5) {
            b5 b5Var = (b5) f5VarCheckAppStatusDirect;
            return new z4(b5Var.a, b5Var.b, b5Var.c);
        }
        if (f5VarCheckAppStatusDirect instanceof c5) {
            return new x4(((c5) f5VarCheckAppStatusDirect).a);
        }
        if (!(f5VarCheckAppStatusDirect instanceof d5)) {
            throw new i4();
        }
        q5 q5VarVerifyKeyWithKeyServerDirect = verifyKeyWithKeyServerDirect(context, strLoadSessionKey);
        if (q5VarVerifyKeyWithKeyServerDirect instanceof p5) {
            return new u4(((p5) q5VarVerifyKeyWithKeyServerDirect).b);
        }
        if (q5VarVerifyKeyWithKeyServerDirect instanceof o5) {
            SecureSessionStore.clearSessionKey(context);
            o5 o5Var = (o5) q5VarVerifyKeyWithKeyServerDirect;
            return new w4(o5Var.a, o5Var.b);
        }
        if (q5VarVerifyKeyWithKeyServerDirect instanceof n5) {
            return new x4(((n5) q5VarVerifyKeyWithKeyServerDirect).a);
        }
        throw new i4();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static /* synthetic */ void ensureBooted$default(SecureRuntime secureRuntime, Context context, Function1 function1, int i, Object obj) {
        if ((i & 2) != 0) {
            function1 = null;
        }
        secureRuntime.ensureBooted(context, (Function1<? super String, q6>) function1);
    }

    public final void ensureBooted(Context context, Function1<? super String, q6> function1) {
        String str;
        a1.g("ctx", context);
        if (function1 != null) {
            function1.invoke("PREPARING");
        }
        lastError = null;
        lastBootDetail = null;
        lastDependencyErrors = null;
        if (function1 != null) {
            function1.invoke("VALIDATING");
        }
        m5 m5VarEnsureBooted = ensureBooted(context, false);
        if (m5VarEnsureBooted instanceof j5) {
            if (function1 != null) {
                function1.invoke("DEPENDENCIES");
            }
            lastError = null;
            lastBootDetail = ((j5) m5VarEnsureBooted).a;
            return;
        }
        if (!(m5VarEnsureBooted instanceof i5)) {
            if (!(m5VarEnsureBooted instanceof g5)) {
                if (m5VarEnsureBooted instanceof l5) {
                    l5 l5Var = (l5) m5VarEnsureBooted;
                    if (l5Var.c) {
                        str = "App version expired";
                    } else {
                        str = "Update required (min v" + l5Var.a + ")";
                    }
                    lastError = str;
                    lastBootDetail = l5Var.b;
                    throw new IllegalStateException(lastError);
                }
                if (!(m5VarEnsureBooted instanceof k5)) {
                    if (m5VarEnsureBooted instanceof h5) {
                        h5 h5Var = (h5) m5VarEnsureBooted;
                        lastError = h5Var.a;
                        lastBootDetail = h5Var.a;
                        throw new IllegalStateException(h5Var.a);
                    }
                    throw new i4();
                }
                k5 k5Var = (k5) m5VarEnsureBooted;
                lastError = "Security violation (" + k5Var.b + ")";
                lastBootDetail = k5Var.b;
                throw new SecurityException(lastError);
            }
            g5 g5Var = (g5) m5VarEnsureBooted;
            lastError = "Device permanently banned: " + g5Var.a;
            lastBootDetail = g5Var.a;
            throw new SecurityException(lastError);
        }
        i5 i5Var = (i5) m5VarEnsureBooted;
        lastError = i5Var.a;
        lastBootDetail = i5Var.a;
        throw new IllegalStateException(i5Var.a);
    }
}
