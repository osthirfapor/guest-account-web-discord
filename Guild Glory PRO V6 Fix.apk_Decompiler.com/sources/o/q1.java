package o;

import android.content.Context;
import android.content.SharedPreferences;
import android.widget.Button;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Serializable;
import java.net.URL;
import java.net.URLConnection;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicBoolean;
import javax.net.ssl.HttpsURLConnection;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class q1 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Serializable d;

    public /* synthetic */ q1(Object obj, Serializable serializable, MainActivity mainActivity, int i) {
        this.a = i;
        this.c = obj;
        this.d = serializable;
        this.b = mainActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        HttpsURLConnection httpsURLConnection = null;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                String str = (String) this.c;
                a1.d(str);
                String str2 = (String) this.d;
                a1.d(str2);
                this.b.S0(str, str2);
                return;
            case 1:
                v5 v5Var = (v5) this.c;
                p4 p4Var = (p4) this.d;
                MainActivity mainActivity = this.b;
                MainActivity.A0 = true;
                MainActivity.B0 = v5Var.b;
                Object obj = p4Var.a;
                if (obj == null) {
                    a1.m("authBtn");
                    throw null;
                }
                ((Button) obj).setEnabled(false);
                mainActivity.Z0(v5Var.b);
                return;
            case 2:
                boolean z2 = MainActivity.z0;
                m4 m4Var = (m4) this.c;
                m4Var.a = true;
                MainActivity.X0((m4) this.d, m4Var, this.b);
                return;
            default:
                String str3 = (String) this.c;
                AtomicBoolean atomicBoolean = (AtomicBoolean) this.d;
                MainActivity mainActivity2 = this.b;
                boolean z3 = MainActivity.z0;
                try {
                    try {
                        URLConnection uRLConnectionOpenConnection = new URL(str3).openConnection();
                        a1.e("null cannot be cast to non-null type javax.net.ssl.HttpsURLConnection", uRLConnectionOpenConnection);
                        HttpsURLConnection httpsURLConnection2 = (HttpsURLConnection) uRLConnectionOpenConnection;
                        httpsURLConnection2.setRequestMethod("GET");
                        httpsURLConnection2.setConnectTimeout(2200);
                        httpsURLConnection2.setReadTimeout(2200);
                        try {
                            int responseCode = httpsURLConnection2.getResponseCode();
                            if (200 <= responseCode && responseCode < 300) {
                                InputStream inputStream = httpsURLConnection2.getInputStream();
                                a1.f("getInputStream(...)", inputStream);
                                BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(inputStream, k.a), 8192);
                                try {
                                    String strK = a1.k(bufferedReader);
                                    a1.h(bufferedReader, null);
                                    String string = e6.F(strK).toString();
                                    String upperCase = "";
                                    if (!m6.v(string, "{")) {
                                        if (string.length() == 2) {
                                            int i = 0;
                                            while (true) {
                                                if (i >= string.length()) {
                                                    upperCase = string.toUpperCase(Locale.ROOT);
                                                    a1.f("toUpperCase(...)", upperCase);
                                                    break;
                                                } else if (!Character.isLetter(string.charAt(i))) {
                                                    break;
                                                } else {
                                                    i++;
                                                }
                                            }
                                        }
                                    } else {
                                        JSONObject jSONObject = new JSONObject(string);
                                        if (jSONObject.optBoolean("success", true)) {
                                            String strOptString = jSONObject.optString("country_code", jSONObject.optString("country", ""));
                                            a1.f("optString(...)", strOptString);
                                            upperCase = e6.F(strOptString).toString().toUpperCase(Locale.ROOT);
                                            a1.f("toUpperCase(...)", upperCase);
                                        }
                                    }
                                    if (upperCase.length() == 2 && atomicBoolean.compareAndSet(false, true)) {
                                        mainActivity2.getClass();
                                        String strD0 = MainActivity.d0(upperCase);
                                        SharedPreferences.Editor editorPutString = mainActivity2.K().edit().putString("detected_country", upperCase).putString("detected_server", strD0);
                                        if (!mainActivity2.K().getBoolean("manual_server_selected", false)) {
                                            editorPutString.putString("preferred_server", strD0);
                                        }
                                        editorPutString.apply();
                                        a aVar = a.a;
                                        Context applicationContext = mainActivity2.getApplicationContext();
                                        a1.f("getApplicationContext(...)", applicationContext);
                                        mainActivity2.g.post(new k0(mainActivity2, aVar.h(applicationContext, upperCase), 1));
                                    }
                                } catch (Throwable th) {
                                    try {
                                        throw th;
                                    } catch (Throwable th2) {
                                        a1.h(bufferedReader, th);
                                        throw th2;
                                    }
                                }
                            }
                            httpsURLConnection2.disconnect();
                        } catch (Throwable unused) {
                            httpsURLConnection = httpsURLConnection2;
                            if (httpsURLConnection == null) {
                                return;
                            } else {
                                httpsURLConnection.disconnect();
                            }
                        }
                    } catch (Throwable unused2) {
                    }
                    return;
                } catch (Throwable unused3) {
                    return;
                }
        }
    }

    public /* synthetic */ q1(MainActivity mainActivity, String str, String str2) {
        this.a = 0;
        this.b = mainActivity;
        this.c = str;
        this.d = str2;
    }
}
