package studio.guild.preview;

import android.content.Context;
import android.security.keystore.KeyGenParameterSpec;
import android.util.Base64;
import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.Key;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.UnrecoverableKeyException;
import java.security.cert.CertificateException;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;
import o.a1;
import o.c;
import o.c6;
import o.e6;
import o.j4;
import o.k;
import o.m0;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class SecureSessionStore {
    private static final String ANDROID_KEYSTORE = "AndroidKeyStore";
    private static final String FIELD_ACTIVE_KEY = "active_key_blob";
    private static final String FIELD_BAN = "ban_blob";
    private static final String FIELD_CONFIG = "config_blob";
    private static final String FIELD_SESSION = "session_blob";
    private static final String FIELD_STATIC_LINKS = "static_links_blob";
    public static final SecureSessionStore INSTANCE = new SecureSessionStore();
    private static final String KEY_ALIAS = "gg_v2_pref_aes";
    private static final String PREF_NAME = "gg_v2_sec_store";

    public static final class SessionState {
        private final String deviceId;
        private final long expiresAtMs;
        private final boolean licenseActive;
        private final String licenseExpiresAt;
        private final String token;

        public SessionState(String str, String str2, long j, boolean z, String str3) {
            a1.g("deviceId", str);
            a1.g("token", str2);
            a1.g("licenseExpiresAt", str3);
            this.deviceId = str;
            this.token = str2;
            this.expiresAtMs = j;
            this.licenseActive = z;
            this.licenseExpiresAt = str3;
        }

        public static /* synthetic */ SessionState copy$default(SessionState sessionState, String str, String str2, long j, boolean z, String str3, int i, Object obj) {
            if ((i & 1) != 0) {
                str = sessionState.deviceId;
            }
            if ((i & 2) != 0) {
                str2 = sessionState.token;
            }
            String str4 = str2;
            if ((i & 4) != 0) {
                j = sessionState.expiresAtMs;
            }
            long j2 = j;
            if ((i & 8) != 0) {
                z = sessionState.licenseActive;
            }
            boolean z2 = z;
            if ((i & 16) != 0) {
                str3 = sessionState.licenseExpiresAt;
            }
            return sessionState.copy(str, str4, j2, z2, str3);
        }

        public final String component1() {
            return this.deviceId;
        }

        public final String component2() {
            return this.token;
        }

        public final long component3() {
            return this.expiresAtMs;
        }

        public final boolean component4() {
            return this.licenseActive;
        }

        public final String component5() {
            return this.licenseExpiresAt;
        }

        public final SessionState copy(String str, String str2, long j, boolean z, String str3) {
            a1.g("deviceId", str);
            a1.g("token", str2);
            a1.g("licenseExpiresAt", str3);
            return new SessionState(str, str2, j, z, str3);
        }

        public boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof SessionState)) {
                return false;
            }
            SessionState sessionState = (SessionState) obj;
            return a1.b(this.deviceId, sessionState.deviceId) && a1.b(this.token, sessionState.token) && this.expiresAtMs == sessionState.expiresAtMs && this.licenseActive == sessionState.licenseActive && a1.b(this.licenseExpiresAt, sessionState.licenseExpiresAt);
        }

        public final String getDeviceId() {
            return this.deviceId;
        }

        public final long getExpiresAtMs() {
            return this.expiresAtMs;
        }

        public final boolean getLicenseActive() {
            return this.licenseActive;
        }

        public final String getLicenseExpiresAt() {
            return this.licenseExpiresAt;
        }

        public final String getToken() {
            return this.token;
        }

        public int hashCode() {
            return this.licenseExpiresAt.hashCode() + ((Boolean.hashCode(this.licenseActive) + ((Long.hashCode(this.expiresAtMs) + m0.a(this.token, this.deviceId.hashCode() * 31, 31)) * 31)) * 31);
        }

        public String toString() {
            return "SessionState(deviceId=" + this.deviceId + ", token=" + this.token + ", expiresAtMs=" + this.expiresAtMs + ", licenseActive=" + this.licenseActive + ", licenseExpiresAt=" + this.licenseExpiresAt + ")";
        }
    }

    private SecureSessionStore() {
    }

    public static final void clearBanMarker(Context context) {
        a1.g("ctx", context);
        try {
            context.getSharedPreferences(PREF_NAME, 0).edit().remove(FIELD_BAN).apply();
        } catch (Throwable unused) {
        }
    }

    public static final void clearSession(Context context) {
        a1.g("ctx", context);
        try {
            context.getSharedPreferences(PREF_NAME, 0).edit().remove(FIELD_SESSION).apply();
        } catch (Throwable unused) {
        }
    }

    public static final void clearSessionKey(Context context) {
        a1.g("ctx", context);
        try {
            context.getSharedPreferences(PREF_NAME, 0).edit().remove(FIELD_ACTIVE_KEY).apply();
        } catch (Throwable unused) {
        }
    }

    private final SecretKey getOrCreateMasterKey() throws NoSuchAlgorithmException, UnrecoverableKeyException, IOException, KeyStoreException, CertificateException, NoSuchProviderException, InvalidAlgorithmParameterException {
        KeyStore keyStore = KeyStore.getInstance(ANDROID_KEYSTORE);
        keyStore.load(null);
        Key key = keyStore.getKey(KEY_ALIAS, null);
        SecretKey secretKey = key instanceof SecretKey ? (SecretKey) key : null;
        if (secretKey != null) {
            return secretKey;
        }
        KeyGenerator keyGenerator = KeyGenerator.getInstance("AES", ANDROID_KEYSTORE);
        KeyGenParameterSpec keyGenParameterSpecBuild = new KeyGenParameterSpec.Builder(KEY_ALIAS, 3).setBlockModes("GCM").setEncryptionPaddings("NoPadding").setKeySize(256).build();
        a1.f("build(...)", keyGenParameterSpecBuild);
        keyGenerator.init(keyGenParameterSpecBuild);
        SecretKey secretKeyGenerateKey = keyGenerator.generateKey();
        a1.f("generateKey(...)", secretKeyGenerateKey);
        return secretKeyGenerateKey;
    }

    public static final boolean hasFreshStaticLinks(Context context, long j) {
        a1.g("ctx", context);
        c6 c6VarLoadStaticLinks = loadStaticLinks(context);
        if (c6VarLoadStaticLinks == null || e6.z(c6VarLoadStaticLinks.a) || e6.z(c6VarLoadStaticLinks.b) || e6.z(c6VarLoadStaticLinks.c)) {
            return false;
        }
        long jCurrentTimeMillis = System.currentTimeMillis() - c6VarLoadStaticLinks.e;
        return 0 <= jCurrentTimeMillis && jCurrentTimeMillis <= j;
    }

    public static /* synthetic */ boolean hasFreshStaticLinks$default(Context context, long j, int i, Object obj) {
        if ((i & 2) != 0) {
            j = 10800000;
        }
        return hasFreshStaticLinks(context, j);
    }

    public static final String loadBanReason(Context context) {
        a1.g("ctx", context);
        String strUnseal = INSTANCE.unseal(context, FIELD_BAN);
        if (strUnseal == null) {
            return null;
        }
        try {
            String strOptString = new JSONObject(strUnseal).optString("reason", "");
            a1.d(strOptString);
            if (e6.z(strOptString)) {
                return null;
            }
            return strOptString;
        } catch (Throwable unused) {
            return null;
        }
    }

    public static final SessionState loadSession(Context context) {
        a1.g("ctx", context);
        String strUnseal = INSTANCE.unseal(context, FIELD_SESSION);
        if (strUnseal == null) {
            return null;
        }
        try {
            JSONObject jSONObject = new JSONObject(strUnseal);
            String strOptString = jSONObject.optString("deviceId", "");
            String strOptString2 = jSONObject.optString("token", "");
            long jOptLong = jSONObject.optLong("expiresAtMs", 0L);
            a1.d(strOptString);
            if (e6.z(strOptString)) {
                return null;
            }
            a1.d(strOptString2);
            if (!e6.z(strOptString2) && jOptLong > 0) {
                boolean zOptBoolean = jSONObject.optBoolean("licenseActive", false);
                String strOptString3 = jSONObject.optString("licenseExpiresAt", "");
                a1.f("optString(...)", strOptString3);
                return new SessionState(strOptString, strOptString2, jOptLong, zOptBoolean, strOptString3);
            }
            return null;
        } catch (Throwable unused) {
            return null;
        }
    }

    public static final String loadSessionKey(Context context) {
        a1.g("ctx", context);
        String strUnseal = INSTANCE.unseal(context, FIELD_ACTIVE_KEY);
        if (strUnseal == null) {
            return "";
        }
        try {
            String strOptString = new JSONObject(strUnseal).optString("key", "");
            a1.f("optString(...)", strOptString);
            return e6.F(strOptString).toString();
        } catch (Throwable unused) {
            return "";
        }
    }

    public static final j4 loadSignedConfig(Context context) {
        a1.g("ctx", context);
        String strUnseal = INSTANCE.unseal(context, FIELD_CONFIG);
        if (strUnseal == null) {
            return null;
        }
        try {
            JSONObject jSONObject = new JSONObject(strUnseal);
            String strOptString = jSONObject.optString("json", "");
            String strOptString2 = jSONObject.optString("sig", "");
            a1.d(strOptString);
            if (e6.z(strOptString)) {
                return null;
            }
            a1.d(strOptString2);
            if (e6.z(strOptString2)) {
                return null;
            }
            return new j4(strOptString, strOptString2);
        } catch (Throwable unused) {
            return null;
        }
    }

    public static final c6 loadStaticLinks(Context context) {
        a1.g("ctx", context);
        String strUnseal = INSTANCE.unseal(context, FIELD_STATIC_LINKS);
        if (strUnseal == null) {
            return null;
        }
        try {
            JSONObject jSONObject = new JSONObject(strUnseal);
            String strOptString = jSONObject.optString("howToGetKeyUrl", "");
            a1.f("optString(...)", strOptString);
            String string = e6.F(strOptString).toString();
            String strOptString2 = jSONObject.optString("howToUseAppUrl", "");
            a1.f("optString(...)", strOptString2);
            String string2 = e6.F(strOptString2).toString();
            String strOptString3 = jSONObject.optString("tgChannelUrl", "");
            a1.f("optString(...)", strOptString3);
            String string3 = e6.F(strOptString3).toString();
            String strOptString4 = jSONObject.optString("tgChannelLabel", "");
            a1.f("optString(...)", strOptString4);
            return new c6(string, string2, string3, e6.F(strOptString4).toString(), jSONObject.optLong("cachedAtMs", 0L));
        } catch (Throwable unused) {
            return null;
        }
    }

    public static final void saveBanMarker(Context context, String str) throws JSONException {
        a1.g("ctx", context);
        a1.g("reason", str);
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("reason", str);
        jSONObject.put("at", System.currentTimeMillis());
        SecureSessionStore secureSessionStore = INSTANCE;
        String string = jSONObject.toString();
        a1.f("toString(...)", string);
        secureSessionStore.seal(context, FIELD_BAN, string);
    }

    public static final void saveSession(Context context, String str, String str2, long j, boolean z, String str3) throws JSONException {
        a1.g("ctx", context);
        a1.g("deviceId", str);
        a1.g("token", str2);
        a1.g("licenseExpiresAt", str3);
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("deviceId", str);
        jSONObject.put("token", str2);
        jSONObject.put("expiresAtMs", j);
        jSONObject.put("licenseActive", z);
        jSONObject.put("licenseExpiresAt", str3);
        SecureSessionStore secureSessionStore = INSTANCE;
        String string = jSONObject.toString();
        a1.f("toString(...)", string);
        secureSessionStore.seal(context, FIELD_SESSION, string);
    }

    public static final void saveSessionKey(Context context, String str) throws JSONException {
        a1.g("ctx", context);
        a1.g("rawKey", str);
        String string = e6.F(str).toString();
        if (string.length() == 0) {
            clearSessionKey(context);
            return;
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("key", string);
        jSONObject.put("at", System.currentTimeMillis());
        SecureSessionStore secureSessionStore = INSTANCE;
        String string2 = jSONObject.toString();
        a1.f("toString(...)", string2);
        secureSessionStore.seal(context, FIELD_ACTIVE_KEY, string2);
    }

    public static final void saveSignedConfig(Context context, String str, String str2) throws JSONException {
        a1.g("ctx", context);
        a1.g("configJson", str);
        a1.g("configSigB64", str2);
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("json", str);
        jSONObject.put("sig", str2);
        SecureSessionStore secureSessionStore = INSTANCE;
        String string = jSONObject.toString();
        a1.f("toString(...)", string);
        secureSessionStore.seal(context, FIELD_CONFIG, string);
    }

    public static final void saveStaticLinks(Context context, String str, String str2, String str3, String str4) throws JSONException {
        a1.g("ctx", context);
        a1.g("howToGetKeyUrl", str);
        a1.g("howToUseAppUrl", str2);
        a1.g("tgChannelUrl", str3);
        a1.g("tgChannelLabel", str4);
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("howToGetKeyUrl", e6.F(str).toString());
        jSONObject.put("howToUseAppUrl", e6.F(str2).toString());
        jSONObject.put("tgChannelUrl", e6.F(str3).toString());
        jSONObject.put("tgChannelLabel", e6.F(str4).toString());
        jSONObject.put("cachedAtMs", System.currentTimeMillis());
        SecureSessionStore secureSessionStore = INSTANCE;
        String string = jSONObject.toString();
        a1.f("toString(...)", string);
        secureSessionStore.seal(context, FIELD_STATIC_LINKS, string);
    }

    private final void seal(Context context, String str, String str2) {
        try {
            SecretKey orCreateMasterKey = getOrCreateMasterKey();
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(1, orCreateMasterKey);
            byte[] iv = cipher.getIV();
            byte[] bytes = str2.getBytes(k.a);
            a1.f("getBytes(...)", bytes);
            byte[] bArrDoFinal = cipher.doFinal(bytes);
            byte[] bArr = new byte[iv.length + bArrDoFinal.length];
            System.arraycopy(iv, 0, bArr, 0, iv.length);
            System.arraycopy(bArrDoFinal, 0, bArr, iv.length, bArrDoFinal.length);
            context.getSharedPreferences(PREF_NAME, 0).edit().putString(str, Base64.encodeToString(bArr, 2)).apply();
        } catch (Throwable unused) {
        }
    }

    private final String unseal(Context context, String str) {
        try {
            String string = context.getSharedPreferences(PREF_NAME, 0).getString(str, null);
            if (string == null) {
                return null;
            }
            byte[] bArrDecode = Base64.decode(string, 2);
            if (bArrDecode.length <= 28) {
                return null;
            }
            byte[] bArrU = c.u(bArrDecode, 0, 12);
            byte[] bArrU2 = c.u(bArrDecode, 12, bArrDecode.length);
            SecretKey orCreateMasterKey = getOrCreateMasterKey();
            Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
            cipher.init(2, orCreateMasterKey, new GCMParameterSpec(128, bArrU));
            byte[] bArrDoFinal = cipher.doFinal(bArrU2);
            a1.f("doFinal(...)", bArrDoFinal);
            return new String(bArrDoFinal, k.a);
        } catch (Throwable unused) {
            return null;
        }
    }
}
