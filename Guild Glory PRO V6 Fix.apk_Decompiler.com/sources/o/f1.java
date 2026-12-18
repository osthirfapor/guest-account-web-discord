package o;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.Toast;
import kotlin.jvm.functions.Function1;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f1 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;

    public /* synthetic */ f1(p4 p4Var, Function1 function1, String str) {
        this.a = 4;
        this.c = p4Var;
        this.d = function1;
        this.b = str;
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0046  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v23, types: [java.lang.Object, java.util.Map] */
    /* JADX WARN: Type inference failed for: r1v29, types: [java.util.Map] */
    /* JADX WARN: Type inference failed for: r1v41 */
    /* JADX WARN: Type inference failed for: r1v42 */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) throws JSONException {
        String str;
        String str2;
        ClipData primaryClip;
        String string;
        CharSequence charSequenceCoerceToText;
        String string2;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                p4 p4Var = (p4) this.c;
                if (e6.z((CharSequence) p4Var.a)) {
                    return;
                }
                Object obj = ((p4) this.d).a;
                if (obj == null) {
                    a1.m("dialog");
                    throw null;
                }
                MainActivity mainActivity = (MainActivity) this.b;
                mainActivity.getClass();
                MainActivity.A((AlertDialog) obj);
                mainActivity.t0((String) p4Var.a);
                return;
            case 1:
                boolean z2 = MainActivity.z0;
                JSONObject jSONObjectPut = new JSONObject().put("guild_id", (String) this.d);
                a1.f("put(...)", jSONObjectPut);
                p4 p4Var2 = (p4) this.c;
                MainActivity mainActivity2 = (MainActivity) this.b;
                mainActivity2.q("select_guild", jSONObjectPut, new n1(mainActivity2, p4Var2, 2));
                return;
            case 2:
                MainActivity mainActivity3 = (MainActivity) this.b;
                boolean z3 = mainActivity3.v;
                mainActivity3.v = true ^ z3;
                a aVar = a.a;
                if (z3) {
                    str = "logs_follow_off";
                    str2 = "Follow: OFF";
                } else {
                    str = "logs_follow_on";
                    str2 = "Follow: ON";
                }
                String strF = a.f(str, str2);
                Button button = (Button) this.c;
                button.setText(strF);
                button.setTextColor(mainActivity3.v ? mainActivity3.c : mainActivity3.e);
                if (mainActivity3.v) {
                    ((ScrollView) this.d).fullScroll(130);
                    return;
                }
                return;
            case 3:
                MainActivity mainActivity4 = (MainActivity) this.b;
                mainActivity4.v = true;
                p4 p4Var3 = (p4) this.c;
                Object obj2 = p4Var3.a;
                if (obj2 == null) {
                    a1.m("followBtn");
                    throw null;
                }
                a aVar2 = a.a;
                ((Button) obj2).setText(a.f("logs_follow_on", "Follow: ON"));
                Object obj3 = p4Var3.a;
                if (obj3 == null) {
                    a1.m("followBtn");
                    throw null;
                }
                ((Button) obj3).setTextColor(mainActivity4.c);
                ((ScrollView) this.d).fullScroll(130);
                return;
            case 4:
                boolean z4 = MainActivity.z0;
                Object obj4 = ((p4) this.c).a;
                if (obj4 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj4).dismiss();
                ((Function1) this.d).invoke((String) this.b);
                return;
            case 5:
                MainActivity mainActivity5 = (MainActivity) this.b;
                c1 c1Var = (c1) this.d;
                p4 p4Var4 = (p4) this.c;
                boolean z5 = MainActivity.z0;
                a aVar3 = a.a;
                String str3 = c1Var.a;
                synchronized (aVar3) {
                    try {
                        a1.g("context", mainActivity5);
                        a1.g("code", str3);
                        c1 c1VarB = a.b(str3);
                        mainActivity5.getSharedPreferences("preview", 0).edit().putString("preferred_lang", c1VarB.a).putBoolean("manual_lang_selected", true).apply();
                        if (a.d.isEmpty()) {
                            a.d = a.d(mainActivity5, "en");
                        }
                        a.e = a1.b(c1VarB.a, "en") ? a.d : a.d(mainActivity5, c1VarB.a);
                        a.c = c1VarB.a;
                    } catch (Throwable th) {
                        throw th;
                    }
                }
                Object obj5 = p4Var4.a;
                if (obj5 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj5).dismiss();
                Toast.makeText(mainActivity5, a.g("lang_changed_toast", c1Var.b), 0).show();
                mainActivity5.s0();
                return;
            default:
                boolean z6 = MainActivity.z0;
                MainActivity mainActivity6 = (MainActivity) this.b;
                Object systemService = mainActivity6.getSystemService("clipboard");
                a1.e("null cannot be cast to non-null type android.content.ClipboardManager", systemService);
                try {
                    primaryClip = ((ClipboardManager) systemService).getPrimaryClip();
                    break;
                } catch (Throwable unused) {
                    primaryClip = null;
                }
                if (primaryClip == null || primaryClip.getItemCount() <= 0) {
                    string = null;
                } else {
                    try {
                        ClipData.Item itemAt = primaryClip.getItemAt(0);
                        if (itemAt == null || (charSequenceCoerceToText = itemAt.coerceToText(mainActivity6)) == null || (string2 = charSequenceCoerceToText.toString()) == null) {
                            string = null;
                        } else {
                            string = e6.F(string2).toString();
                        }
                        break;
                    } catch (Throwable unused2) {
                    }
                }
                if (string == null || string.length() == 0) {
                    a aVar4 = a.a;
                    Toast.makeText(mainActivity6, a.f("gate_clipboard_empty", "Clipboard is empty"), 0).show();
                    return;
                }
                EditText editText = (EditText) this.c;
                editText.setText(string);
                editText.setSelection(string.length());
                editText.setError(null);
                GradientDrawable gradientDrawableP = mainActivity6.p(mainActivity6.a, 14);
                gradientDrawableP.setStroke(mainActivity6.B(1), -10135693);
                ((LinearLayout) this.d).setBackground(gradientDrawableP);
                return;
        }
    }

    public /* synthetic */ f1(p4 p4Var, MainActivity mainActivity, p4 p4Var2) {
        this.a = 0;
        this.c = p4Var;
        this.b = mainActivity;
        this.d = p4Var2;
    }

    public /* synthetic */ f1(MainActivity mainActivity, Object obj, ViewGroup viewGroup, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = obj;
        this.d = viewGroup;
    }

    public /* synthetic */ f1(MainActivity mainActivity, Object obj, p4 p4Var, int i) {
        this.a = i;
        this.b = mainActivity;
        this.d = obj;
        this.c = p4Var;
    }
}
