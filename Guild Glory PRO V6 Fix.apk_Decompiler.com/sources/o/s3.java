package o;

import android.content.Context;
import android.content.SharedPreferences;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.LinkedHashMap;
import java.util.Map;
import kotlin.jvm.functions.Function0;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s3 implements Function0 {
    public final /* synthetic */ int a = 1;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ TextView c;
    public final /* synthetic */ p4 d;
    public final /* synthetic */ Object e;
    public final /* synthetic */ Object f;
    public final /* synthetic */ Object g;
    public final /* synthetic */ Object h;

    public /* synthetic */ s3(EditText editText, LinearLayout linearLayout, MainActivity mainActivity, TextView textView, CheckBox checkBox, SharedPreferences sharedPreferences, p4 p4Var) {
        this.e = editText;
        this.f = linearLayout;
        this.b = mainActivity;
        this.c = textView;
        this.g = checkBox;
        this.h = sharedPreferences;
        this.d = p4Var;
    }

    @Override // kotlin.jvm.functions.Function0
    public final Object invoke() {
        String str;
        String str2;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                MainActivity mainActivity = this.b;
                mainActivity.getClass();
                if (MainActivity.l1()) {
                    m4 m4Var = (m4) this.e;
                    if (!m4Var.a) {
                        m4Var.a = true;
                        m4 m4Var2 = (m4) this.f;
                        m4Var2.a = false;
                        p4 p4Var = this.d;
                        Object obj = p4Var.a;
                        if (obj == null) {
                            a1.m("installBtn");
                            throw null;
                        }
                        ((Button) obj).setEnabled(false);
                        Object obj2 = p4Var.a;
                        if (obj2 == null) {
                            a1.m("installBtn");
                            throw null;
                        }
                        a aVar = a.a;
                        ((Button) obj2).setText(a.f("mod_installing_btn", "Installing Modules..."));
                        p4 p4Var2 = (p4) this.g;
                        Object obj3 = p4Var2.a;
                        if (obj3 == null) {
                            a1.m("continueBtn");
                            throw null;
                        }
                        ((Button) obj3).setVisibility(8);
                        String strF = a.f("mod_extracting_lbl", "Inspecting Python packages & attesting device...");
                        TextView textView = this.c;
                        textView.setText(strF);
                        int i = mainActivity.c;
                        textView.setTextColor(i);
                        LinkedHashMap linkedHashMap = (LinkedHashMap) this.h;
                        for (Map.Entry entry : linkedHashMap.entrySet()) {
                            String str3 = (String) entry.getKey();
                            TextView textView2 = (TextView) entry.getValue();
                            if (a1.b(str3, "ram_engine")) {
                                a aVar2 = a.a;
                                str = "mod_waiting";
                                str2 = "Attesting...";
                            } else {
                                a aVar3 = a.a;
                                str = "mod_installing_badge";
                                str2 = "Checking...";
                            }
                            textView2.setText(a.f(str, str2));
                            textView2.setTextColor(i);
                        }
                        a4 a4Var = new a4(m4Var, mainActivity, textView);
                        mainActivity.g.postDelayed(a4Var, 250L);
                        n0 n0Var = n0.a;
                        Context applicationContext = mainActivity.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext);
                        n0.g(applicationContext, new s2(mainActivity, a4Var, linkedHashMap, textView, m4Var, p4Var, m4Var2, p4Var2));
                    }
                } else {
                    mainActivity.G();
                }
                return q6.c;
            default:
                MainActivity.H((EditText) this.e, (LinearLayout) this.f, this.b, this.c, (CheckBox) this.g, (SharedPreferences) this.h, this.d);
                return q6.c;
        }
    }

    public /* synthetic */ s3(TextView textView, LinkedHashMap linkedHashMap, m4 m4Var, m4 m4Var2, p4 p4Var, p4 p4Var2, MainActivity mainActivity) {
        this.b = mainActivity;
        this.e = m4Var;
        this.f = m4Var2;
        this.d = p4Var;
        this.g = p4Var2;
        this.c = textView;
        this.h = linkedHashMap;
    }
}
