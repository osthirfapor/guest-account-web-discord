package studio.guild.preview;

import android.content.Context;
import android.media.MediaDrm;
import android.os.Build;
import android.provider.Settings;
import android.security.keystore.KeyGenParameterSpec;
import android.util.Base64;
import java.io.IOException;
import java.security.InvalidAlgorithmParameterException;
import java.security.InvalidKeyException;
import java.security.Key;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.security.KeyStoreException;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.NoSuchProviderException;
import java.security.PrivateKey;
import java.security.Signature;
import java.security.SignatureException;
import java.security.UnrecoverableKeyException;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.spec.ECGenParameterSpec;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Locale;
import java.util.UUID;
import o.a1;
import o.e6;
import o.k;
import o.w0;

/* JADX INFO: loaded from: classes.dex */
public final class HardwareIdentity {
    private static final String ANDROID_KEYSTORE = "AndroidKeyStore";
    public static final String SIGN_ALIAS = "gg_v2_device_sign";
    public static final String WRAP_ALIAS = "gg_v2_device_wrap";
    public static final HardwareIdentity INSTANCE = new HardwareIdentity();
    private static final UUID WIDEVINE_UUID = UUID.fromString("edef8ba9-79d6-4ace-a3c8-27dcd51d21ed");

    private HardwareIdentity() {
    }

    public static final void clearKeys() {
        try {
            KeyStore keyStore = KeyStore.getInstance(ANDROID_KEYSTORE);
            keyStore.load(null);
            if (keyStore.containsAlias(SIGN_ALIAS)) {
                keyStore.deleteEntry(SIGN_ALIAS);
            }
            if (keyStore.containsAlias(WRAP_ALIAS)) {
                keyStore.deleteEntry(WRAP_ALIAS);
            }
        } catch (Throwable unused) {
        }
    }

    public static final String computeHardwareFingerprint(Context context) {
        String str = "";
        a1.g("ctx", context);
        String widevineUniqueIdHex = INSTANCE.readWidevineUniqueIdHex();
        try {
            String string = Settings.Secure.getString(context.getContentResolver(), "android_id");
            if (string != null) {
                str = string;
            }
        } catch (Throwable unused) {
        }
        StringBuilder sb = new StringBuilder("GG_HWFP_V2|");
        sb.append(widevineUniqueIdHex);
        sb.append('|');
        sb.append(Build.BRAND);
        sb.append('|');
        sb.append(Build.MANUFACTURER);
        sb.append('|');
        sb.append(Build.MODEL);
        sb.append('|');
        sb.append(Build.DEVICE);
        sb.append('|');
        sb.append(Build.BOARD);
        sb.append('|');
        sb.append(Build.HARDWARE);
        sb.append('|');
        sb.append(Build.FINGERPRINT);
        sb.append('|');
        if (widevineUniqueIdHex.length() == 0) {
            sb.append(str);
        }
        String string2 = sb.toString();
        a1.f("toString(...)", string2);
        byte[] bytes = string2.getBytes(k.a);
        a1.f("getBytes(...)", bytes);
        return sha256Hex(bytes);
    }

    public static final String computeStableDeviceId(Context context) {
        a1.g("ctx", context);
        String string = e6.F(computeHardwareFingerprint(context)).toString();
        Locale locale = Locale.ROOT;
        String lowerCase = string.toLowerCase(locale);
        a1.f("toLowerCase(...)", lowerCase);
        if (lowerCase.length() >= 8) {
            byte[] bytes = "GG_HWID_V2|".concat(lowerCase).getBytes(k.a);
            a1.f("getBytes(...)", bytes);
            String strEncodeToString = Base64.encodeToString(sha256Bytes(bytes), 11);
            a1.f("encodeToString(...)", strEncodeToString);
            return strEncodeToString;
        }
        String lowerCase2 = e6.F(getAndroidIdSoft(context)).toString().toLowerCase(locale);
        a1.f("toLowerCase(...)", lowerCase2);
        if (lowerCase2.length() < 6) {
            return getOrCreateDeviceId(context);
        }
        byte[] bytes2 = "GG_AIDID_V2|".concat(lowerCase2).getBytes(k.a);
        a1.f("getBytes(...)", bytes2);
        String strEncodeToString2 = Base64.encodeToString(sha256Bytes(bytes2), 11);
        a1.f("encodeToString(...)", strEncodeToString2);
        return strEncodeToString2;
    }

    private final void generateEcSigningKey(byte[] bArr, boolean z) throws NoSuchAlgorithmException, NoSuchProviderException, InvalidAlgorithmParameterException {
        KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("EC", ANDROID_KEYSTORE);
        KeyGenParameterSpec.Builder attestationChallenge = new KeyGenParameterSpec.Builder(SIGN_ALIAS, 4).setAlgorithmParameterSpec(new ECGenParameterSpec("secp256r1")).setDigests("SHA-256").setAttestationChallenge(bArr);
        a1.f("setAttestationChallenge(...)", attestationChallenge);
        if (Build.VERSION.SDK_INT >= 28 && z) {
            attestationChallenge.setIsStrongBoxBacked(true);
        }
        keyPairGenerator.initialize(attestationChallenge.build());
        keyPairGenerator.generateKeyPair();
    }

    private final void generateRsaWrapKey(byte[] bArr, boolean z) throws NoSuchAlgorithmException, NoSuchProviderException, InvalidAlgorithmParameterException {
        KeyPairGenerator keyPairGenerator = KeyPairGenerator.getInstance("RSA", ANDROID_KEYSTORE);
        KeyGenParameterSpec.Builder attestationChallenge = new KeyGenParameterSpec.Builder(WRAP_ALIAS, 2).setKeySize(2048).setDigests("SHA-256", "SHA-1").setEncryptionPaddings("OAEPPadding").setAttestationChallenge(bArr);
        a1.f("setAttestationChallenge(...)", attestationChallenge);
        if (Build.VERSION.SDK_INT >= 28 && z) {
            attestationChallenge.setIsStrongBoxBacked(true);
        }
        keyPairGenerator.initialize(attestationChallenge.build());
        keyPairGenerator.generateKeyPair();
    }

    public static final String getAndroidIdSoft(Context context) {
        String string;
        a1.g("ctx", context);
        try {
            string = Settings.Secure.getString(context.getContentResolver(), "android_id");
            if (string == null) {
                string = "";
            }
        } catch (Throwable unused) {
        }
        if (e6.z(string)) {
            return "";
        }
        byte[] bytes = "GG_AID_V2|".concat(string).getBytes(k.a);
        a1.f("getBytes(...)", bytes);
        return sha256Hex(bytes);
    }

    public static final String getOrCreateDeviceId(Context context) {
        a1.g("ctx", context);
        String lowerCase = e6.F(computeHardwareFingerprint(context)).toString().toLowerCase(Locale.ROOT);
        a1.f("toLowerCase(...)", lowerCase);
        if (lowerCase.length() >= 8) {
            byte[] bytes = "GG_HWID_V2|".concat(lowerCase).getBytes(k.a);
            a1.f("getBytes(...)", bytes);
            String strEncodeToString = Base64.encodeToString(sha256Bytes(bytes), 11);
            a1.f("encodeToString(...)", strEncodeToString);
            return strEncodeToString;
        }
        try {
            KeyStore keyStore = KeyStore.getInstance(ANDROID_KEYSTORE);
            keyStore.load(null);
            Certificate certificate = keyStore.getCertificate(SIGN_ALIAS);
            Certificate certificate2 = keyStore.getCertificate(WRAP_ALIAS);
            if (certificate == null || certificate2 == null) {
                lowerCase = e6.E(24, lowerCase);
            } else {
                byte[] encoded = certificate.getPublicKey().getEncoded();
                byte[] encoded2 = certificate2.getPublicKey().getEncoded();
                byte[] bArr = new byte[encoded.length + encoded2.length];
                System.arraycopy(encoded, 0, bArr, 0, encoded.length);
                System.arraycopy(encoded2, 0, bArr, encoded.length, encoded2.length);
                lowerCase = Base64.encodeToString(sha256Bytes(bArr), 11);
            }
            return lowerCase;
        } catch (Throwable unused) {
            return e6.E(24, lowerCase);
        }
    }

    public static final boolean hasActiveKeys() {
        try {
            KeyStore keyStore = KeyStore.getInstance(ANDROID_KEYSTORE);
            keyStore.load(null);
            return keyStore.containsAlias(SIGN_ALIAS) && keyStore.containsAlias(WRAP_ALIAS);
        } catch (Throwable unused) {
            return false;
        }
    }

    private final String readWidevineUniqueIdHex() {
        String strSha256Hex = "";
        MediaDrm mediaDrm = null;
        try {
            try {
                MediaDrm mediaDrm2 = new MediaDrm(WIDEVINE_UUID);
                try {
                    byte[] propertyByteArray = mediaDrm2.getPropertyByteArray("deviceUniqueId");
                    a1.f("getPropertyByteArray(...)", propertyByteArray);
                    strSha256Hex = propertyByteArray.length == 0 ? "" : sha256Hex(propertyByteArray);
                    if (Build.VERSION.SDK_INT >= 28) {
                        mediaDrm2.release();
                    } else {
                        mediaDrm2.release();
                    }
                } catch (Throwable unused) {
                    mediaDrm = mediaDrm2;
                    if (Build.VERSION.SDK_INT >= 28) {
                        if (mediaDrm != null) {
                            mediaDrm.release();
                        }
                    } else if (mediaDrm != null) {
                        mediaDrm.release();
                    }
                }
            } catch (Throwable unused2) {
            }
        } catch (Throwable unused3) {
        }
        return strSha256Hex;
    }

    public static final byte[] sha256Bytes(byte[] bArr) {
        a1.g("data", bArr);
        byte[] bArrDigest = MessageDigest.getInstance("SHA-256").digest(bArr);
        a1.f("digest(...)", bArrDigest);
        return bArrDigest;
    }

    public static final String sha256Hex(byte[] bArr) {
        a1.g("data", bArr);
        byte[] bArrSha256Bytes = sha256Bytes(bArr);
        StringBuilder sb = new StringBuilder(bArrSha256Bytes.length * 2);
        for (byte b : bArrSha256Bytes) {
            sb.append(String.format("%02x", Arrays.copyOf(new Object[]{Integer.valueOf(b & 255)}, 1)));
        }
        String string = sb.toString();
        a1.f("toString(...)", string);
        return string;
    }

    public final w0 generateAttestedKeyPairs(String str) throws NoSuchAlgorithmException, UnrecoverableKeyException, SignatureException, IOException, InvalidKeyException, KeyStoreException, CertificateException, NoSuchProviderException, InvalidAlgorithmParameterException {
        a1.g("challengeUtf8", str);
        byte[] bytes = str.getBytes(k.a);
        a1.f("getBytes(...)", bytes);
        KeyStore keyStore = KeyStore.getInstance(ANDROID_KEYSTORE);
        keyStore.load(null);
        try {
            if (keyStore.containsAlias(SIGN_ALIAS)) {
                keyStore.deleteEntry(SIGN_ALIAS);
            }
        } catch (Throwable unused) {
        }
        try {
            if (keyStore.containsAlias(WRAP_ALIAS)) {
                keyStore.deleteEntry(WRAP_ALIAS);
            }
        } catch (Throwable unused2) {
        }
        if (Build.VERSION.SDK_INT >= 28) {
            try {
                generateEcSigningKey(bytes, true);
            } catch (Throwable unused3) {
                generateEcSigningKey(bytes, false);
            }
            try {
                generateRsaWrapKey(bytes, true);
            } catch (Throwable unused4) {
                generateRsaWrapKey(bytes, false);
            }
        } else {
            generateEcSigningKey(bytes, false);
            generateRsaWrapKey(bytes, false);
        }
        keyStore.load(null);
        Certificate[] certificateChain = keyStore.getCertificateChain(SIGN_ALIAS);
        if (certificateChain == null) {
            throw new SecurityException("Signing key attestation chain unavailable");
        }
        Certificate[] certificateChain2 = keyStore.getCertificateChain(WRAP_ALIAS);
        if (certificateChain2 == null) {
            throw new SecurityException("Wrap key attestation chain unavailable");
        }
        if (certificateChain.length < 2 || certificateChain2.length < 2) {
            throw new SecurityException("Device does not support hardware Key Attestation");
        }
        byte[] encoded = certificateChain[0].getPublicKey().getEncoded();
        byte[] encoded2 = certificateChain2[0].getPublicKey().getEncoded();
        byte[] bArr = new byte[encoded.length + encoded2.length];
        System.arraycopy(encoded, 0, bArr, 0, encoded.length);
        System.arraycopy(encoded2, 0, bArr, encoded.length, encoded2.length);
        String strEncodeToString = Base64.encodeToString(sha256Bytes(bArr), 11);
        String strSha256Hex = sha256Hex(encoded2);
        Key key = keyStore.getKey(SIGN_ALIAS, null);
        PrivateKey privateKey = key instanceof PrivateKey ? (PrivateKey) key : null;
        if (privateKey == null) {
            throw new SecurityException("Signing private key missing from Keystore");
        }
        byte[] bytes2 = ("ATTEST_V2:" + str + ":" + strSha256Hex).getBytes(k.a);
        a1.f("getBytes(...)", bytes2);
        Signature signature = Signature.getInstance("SHA256withECDSA");
        signature.initSign(privateKey);
        signature.update(bytes2);
        byte[] bArrSign = signature.sign();
        a1.d(strEncodeToString);
        ArrayList arrayList = new ArrayList(certificateChain.length);
        for (Certificate certificate : certificateChain) {
            arrayList.add(Base64.encodeToString(certificate.getEncoded(), 2));
        }
        ArrayList arrayList2 = new ArrayList(certificateChain2.length);
        for (Certificate certificate2 : certificateChain2) {
            arrayList2.add(Base64.encodeToString(certificate2.getEncoded(), 2));
        }
        String strEncodeToString2 = Base64.encodeToString(bArrSign, 2);
        a1.f("encodeToString(...)", strEncodeToString2);
        return new w0(strEncodeToString, strSha256Hex, arrayList, arrayList2, strEncodeToString2);
    }

    public final PrivateKey getWrapPrivateKey() {
        KeyStore keyStore = KeyStore.getInstance(ANDROID_KEYSTORE);
        keyStore.load(null);
        Key key = keyStore.getKey(WRAP_ALIAS, null);
        PrivateKey privateKey = key instanceof PrivateKey ? (PrivateKey) key : null;
        if (privateKey != null) {
            return privateKey;
        }
        throw new SecurityException("Device wrap private key missing");
    }

    public final String signCanonicalRequest(String str, String str2, long j, String str3, byte[] bArr) throws NoSuchAlgorithmException, UnrecoverableKeyException, SignatureException, IOException, InvalidKeyException, KeyStoreException, CertificateException {
        a1.g("method", str);
        a1.g("pathWithQuery", str2);
        a1.g("nonce", str3);
        a1.g("bodyBytes", bArr);
        KeyStore keyStore = KeyStore.getInstance(ANDROID_KEYSTORE);
        keyStore.load(null);
        Key key = keyStore.getKey(SIGN_ALIAS, null);
        PrivateKey privateKey = key instanceof PrivateKey ? (PrivateKey) key : null;
        if (privateKey == null) {
            throw new SecurityException("Device signing key missing");
        }
        String upperCase = str.toUpperCase(Locale.ROOT);
        a1.f("toUpperCase(...)", upperCase);
        String str4 = upperCase + "\n" + str2 + "\n" + j + "\n" + str3 + "\n" + sha256Hex(bArr);
        Signature signature = Signature.getInstance("SHA256withECDSA");
        signature.initSign(privateKey);
        byte[] bytes = str4.getBytes(k.a);
        a1.f("getBytes(...)", bytes);
        signature.update(bytes);
        String strEncodeToString = Base64.encodeToString(signature.sign(), 2);
        a1.f("encodeToString(...)", strEncodeToString);
        return strEncodeToString;
    }
}
