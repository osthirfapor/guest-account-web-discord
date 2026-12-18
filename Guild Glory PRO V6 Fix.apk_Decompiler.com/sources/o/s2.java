package o;

import android.content.Context;
import android.graphics.Color;
import android.os.Handler;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import java.io.Serializable;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s2 implements Function2, Function1 {
    public final /* synthetic */ MainActivity a;
    public final /* synthetic */ p4 b;
    public final /* synthetic */ p4 c;
    public final /* synthetic */ TextView d;
    public final /* synthetic */ Object e;
    public final /* synthetic */ Object f;
    public final /* synthetic */ Serializable g;
    public final /* synthetic */ Object h;

    public /* synthetic */ s2(MainActivity mainActivity, a4 a4Var, LinkedHashMap linkedHashMap, TextView textView, m4 m4Var, p4 p4Var, m4 m4Var2, p4 p4Var2) {
        this.a = mainActivity;
        this.e = a4Var;
        this.f = linkedHashMap;
        this.d = textView;
        this.g = m4Var;
        this.b = p4Var;
        this.h = m4Var2;
        this.c = p4Var2;
    }

    @Override // kotlin.jvm.functions.Function1
    public Object invoke(Object obj) {
        String strOptString;
        JSONObject jSONObject = (JSONObject) obj;
        boolean z = MainActivity.z0;
        a1.g("res", jSONObject);
        MainActivity mainActivity = this.a;
        if (!mainActivity.isFinishing() && !mainActivity.isDestroyed()) {
            if (jSONObject.optBoolean("ok", false)) {
                JSONObject jSONObjectOptJSONObject = jSONObject.optJSONObject("guild");
                String str = (String) this.e;
                if (jSONObjectOptJSONObject != null && (strOptString = jSONObjectOptJSONObject.optString("guild_id", str)) != null) {
                    str = strOptString;
                }
                p4 p4Var = this.b;
                p4Var.a = str;
                ((EditText) this.f).setEnabled(false);
                p4 p4Var2 = this.c;
                Object obj2 = p4Var2.a;
                if (obj2 == null) {
                    a1.m("saveIdBtn");
                    throw null;
                }
                ((Button) obj2).setText("✓ Guild ID Saved (" + p4Var.a + ")");
                Object obj3 = p4Var2.a;
                if (obj3 == null) {
                    a1.m("saveIdBtn");
                    throw null;
                }
                ((Button) obj3).setEnabled(false);
                Object obj4 = p4Var2.a;
                if (obj4 == null) {
                    a1.m("saveIdBtn");
                    throw null;
                }
                ((Button) obj4).setAlpha(0.65f);
                p4 p4Var3 = (p4) this.g;
                Object obj5 = p4Var3.a;
                if (obj5 == null) {
                    a1.m("rejoinBtn");
                    throw null;
                }
                ((Button) obj5).setVisibility(0);
                Object obj6 = p4Var3.a;
                if (obj6 == null) {
                    a1.m("rejoinBtn");
                    throw null;
                }
                ((Button) obj6).setEnabled(true);
                Object obj7 = p4Var3.a;
                if (obj7 == null) {
                    a1.m("rejoinBtn");
                    throw null;
                }
                ((Button) obj7).setAlpha(1.0f);
                int iRgb = Color.rgb(52, 227, 154);
                TextView textView = this.d;
                textView.setTextColor(iRgb);
                a aVar = a.a;
                textView.setText(a.f("guild_saved_tap_rejoin", "New Guild ID saved! Now tap Re-join Team below to re-send join requests."));
                Toast.makeText(mainActivity, "Guild ID updated -> " + p4Var.a, 0).show();
                if (!mainActivity.l) {
                    mainActivity.B0();
                }
            } else {
                Button button = (Button) this.h;
                button.setEnabled(true);
                button.setAlpha(1.0f);
                Toast.makeText(mainActivity, jSONObject.optString("error", "Update failed"), 1).show();
            }
        }
        return q6.c;
    }

    public /* synthetic */ s2(MainActivity mainActivity, p4 p4Var, String str, EditText editText, p4 p4Var2, p4 p4Var3, TextView textView, Button button) {
        this.a = mainActivity;
        this.b = p4Var;
        this.e = str;
        this.f = editText;
        this.c = p4Var2;
        this.g = p4Var3;
        this.d = textView;
        this.h = button;
    }

    @Override // kotlin.jvm.functions.Function2
    public Object invoke(Object obj, Object obj2) {
        final boolean zBooleanValue = ((Boolean) obj).booleanValue();
        final String str = (String) obj2;
        final MainActivity mainActivity = this.a;
        Handler handler = mainActivity.g;
        final a4 a4Var = (a4) this.e;
        final LinkedHashMap linkedHashMap = (LinkedHashMap) this.f;
        final TextView textView = this.d;
        final m4 m4Var = (m4) this.g;
        final p4 p4Var = this.b;
        final m4 m4Var2 = (m4) this.h;
        final p4 p4Var2 = this.c;
        handler.post(new Runnable() { // from class: o.a3
            @Override // java.lang.Runnable
            public final void run() {
                final MainActivity mainActivity2 = mainActivity;
                mainActivity2.g.removeCallbacks(a4Var);
                if (mainActivity2.isFinishing() || mainActivity2.isDestroyed()) {
                    return;
                }
                final LinkedHashMap linkedHashMap2 = linkedHashMap;
                final TextView textView2 = textView;
                final m4 m4Var3 = m4Var;
                final p4 p4Var3 = p4Var;
                if (!zBooleanValue) {
                    final String str2 = str;
                    mainActivity2.h.execute(new Runnable() { // from class: o.i3
                        @Override // java.lang.Runnable
                        public final void run() {
                            boolean z = MainActivity.z0;
                            SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                            final MainActivity mainActivity3 = mainActivity2;
                            Context applicationContext = mainActivity3.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext);
                            final JSONObject jSONObjectInspectLocalModules = secureRuntime.inspectLocalModules(applicationContext);
                            Handler handler2 = mainActivity3.g;
                            final m4 m4Var4 = m4Var3;
                            final p4 p4Var4 = p4Var3;
                            final TextView textView3 = textView2;
                            final LinkedHashMap linkedHashMap3 = linkedHashMap2;
                            final String str3 = str2;
                            handler2.post(new Runnable() { // from class: o.p3
                                @Override // java.lang.Runnable
                                public final void run() {
                                    boolean z2 = MainActivity.z0;
                                    MainActivity mainActivity4 = mainActivity3;
                                    if (mainActivity4.isFinishing() || mainActivity4.isDestroyed()) {
                                        return;
                                    }
                                    m4Var4.a = false;
                                    p4 p4Var5 = p4Var4;
                                    Object obj3 = p4Var5.a;
                                    if (obj3 == null) {
                                        a1.m("installBtn");
                                        throw null;
                                    }
                                    ((Button) obj3).setEnabled(true);
                                    Object obj4 = p4Var5.a;
                                    if (obj4 == null) {
                                        a1.m("installBtn");
                                        throw null;
                                    }
                                    a aVar = a.a;
                                    ((Button) obj4).setText(a.f("mod_retry_btn", "Retry Install Modules"));
                                    String strF = str3;
                                    if (strF == null) {
                                        strF = a.f("mod_fail_lbl", "Module installation failed");
                                    }
                                    TextView textView4 = textView3;
                                    textView4.setText(strF);
                                    textView4.setTextColor(Color.rgb(255, 110, 110));
                                    LinkedHashMap linkedHashMap4 = linkedHashMap3;
                                    JSONObject jSONObject = jSONObjectInspectLocalModules;
                                    if (jSONObject != null) {
                                        MainActivity.U(linkedHashMap4, jSONObject);
                                    } else {
                                        for (Map.Entry entry : linkedHashMap4.entrySet()) {
                                            String str4 = (String) entry.getKey();
                                            TextView textView5 = (TextView) entry.getValue();
                                            if (!a1.b(str4, "ram_engine")) {
                                                a aVar2 = a.a;
                                                textView5.setText(a.f("toast_start_failed", "Failed"));
                                                textView5.setTextColor(Color.rgb(255, 110, 110));
                                            }
                                        }
                                    }
                                    TextView textView6 = (TextView) linkedHashMap4.get("ram_engine");
                                    if (textView6 != null) {
                                        a aVar3 = a.a;
                                        textView6.setText(a.f("mod_missing", "Missing"));
                                        textView6.setTextColor(Color.rgb(255, 110, 110));
                                    }
                                }
                            });
                        }
                    });
                    return;
                }
                TextView textView3 = (TextView) linkedHashMap2.get("ram_engine");
                if (textView3 != null) {
                    a aVar = a.a;
                    textView3.setText(a.f("mod_verifying_ram", "Verifying RAM..."));
                }
                a aVar2 = a.a;
                textView2.setText(a.f("mod_verifying_lbl", "Verifying installed device modules & 100% RAM execution..."));
                n0 n0Var = n0.a;
                Context applicationContext = mainActivity2.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext);
                final m4 m4Var4 = m4Var2;
                final p4 p4Var4 = p4Var2;
                n0Var.a(applicationContext, "verify_runtime", new JSONObject(), new Function1() { // from class: o.j3
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj3) {
                        final JSONObject jSONObject = (JSONObject) obj3;
                        boolean z = MainActivity.z0;
                        a1.g("verifyRes", jSONObject);
                        final MainActivity mainActivity3 = mainActivity2;
                        Handler handler2 = mainActivity3.g;
                        final m4 m4Var5 = m4Var3;
                        final LinkedHashMap linkedHashMap3 = linkedHashMap2;
                        final m4 m4Var6 = m4Var4;
                        final p4 p4Var5 = p4Var3;
                        final p4 p4Var6 = p4Var4;
                        final TextView textView4 = textView2;
                        handler2.post(new Runnable() { // from class: o.o3
                            @Override // java.lang.Runnable
                            public final void run() {
                                String str3;
                                boolean z2 = MainActivity.z0;
                                MainActivity mainActivity4 = mainActivity3;
                                if (mainActivity4.isFinishing() || mainActivity4.isDestroyed()) {
                                    return;
                                }
                                m4Var5.a = false;
                                JSONObject jSONObject2 = jSONObject;
                                boolean zOptBoolean = jSONObject2.optBoolean("ok", true);
                                boolean zOptBoolean2 = jSONObject2.optBoolean("ram_only", true);
                                int iOptInt = jSONObject2.optInt("ram_count", 10);
                                LinkedHashMap linkedHashMap4 = linkedHashMap3;
                                MainActivity.U(linkedHashMap4, jSONObject2);
                                TextView textView5 = (TextView) linkedHashMap4.get("ram_engine");
                                if (textView5 != null) {
                                    if (zOptBoolean2) {
                                        str3 = iOptInt + " · RAM";
                                    } else {
                                        str3 = "RAM";
                                    }
                                    textView5.setText(str3);
                                    textView5.setTextColor(zOptBoolean2 ? Color.rgb(52, 227, 154) : Color.rgb(255, 180, 90));
                                }
                                p4 p4Var7 = p4Var5;
                                TextView textView6 = textView4;
                                if (!zOptBoolean) {
                                    Object obj4 = p4Var7.a;
                                    if (obj4 == null) {
                                        a1.m("installBtn");
                                        throw null;
                                    }
                                    ((Button) obj4).setEnabled(true);
                                    Object obj5 = p4Var7.a;
                                    if (obj5 == null) {
                                        a1.m("installBtn");
                                        throw null;
                                    }
                                    a aVar3 = a.a;
                                    ((Button) obj5).setText(a.f("mod_retry_btn", "Retry Install Modules"));
                                    textView6.setText(a.f("mod_err_verify_lbl", "One or more required modules failed verification."));
                                    textView6.setTextColor(Color.rgb(255, 110, 110));
                                    return;
                                }
                                m4 m4Var7 = m4Var6;
                                m4Var7.a = true;
                                mainActivity4.K().edit().putBoolean("modules_installed", true).putString("modules_installed_ver", mainActivity4.u0).apply();
                                Object obj6 = p4Var7.a;
                                if (obj6 == null) {
                                    a1.m("installBtn");
                                    throw null;
                                }
                                a aVar4 = a.a;
                                ((Button) obj6).setText(a.f("mod_done_btn", "Modules Installed (100% RAM)"));
                                Object obj7 = p4Var7.a;
                                if (obj7 == null) {
                                    a1.m("installBtn");
                                    throw null;
                                }
                                ((Button) obj7).setEnabled(true);
                                Object obj8 = p4Var6.a;
                                if (obj8 == null) {
                                    a1.m("continueBtn");
                                    throw null;
                                }
                                ((Button) obj8).setVisibility(0);
                                textView6.setText(a.f("mod_all_ok_lbl", "All modules installed! Running 100% in RAM."));
                                textView6.setTextColor(Color.rgb(52, 227, 154));
                                Toast.makeText(mainActivity4, a.f("mod_done_toast", "Modules installed · Engine running 100% in RAM"), 0).show();
                                mainActivity4.g.postDelayed(new j0(mainActivity4, m4Var7, 9), 950L);
                            }
                        });
                        return q6.c;
                    }
                });
            }
        });
        return q6.c;
    }
}
