package o;

import android.content.Context;
import android.graphics.Color;
import android.widget.Button;
import android.widget.TextView;
import java.io.Serializable;
import kotlin.jvm.functions.Function1;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h0 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Serializable c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;

    public /* synthetic */ h0(Object obj, Serializable serializable, Object obj2, Object obj3, int i) {
        this.a = i;
        this.b = obj;
        this.c = serializable;
        this.d = obj2;
        this.e = obj3;
    }

    @Override // java.lang.Runnable
    public final void run() throws JSONException {
        JSONObject jSONObjectPut;
        switch (this.a) {
            case 0:
                Context context = (Context) this.b;
                String str = (String) this.c;
                JSONObject jSONObject = (JSONObject) this.d;
                Function1 function1 = (Function1) this.e;
                try {
                    jSONObjectPut = SecureRuntime.INSTANCE.call(context, str, jSONObject);
                    break;
                } catch (Throwable th) {
                    JSONObject jSONObjectPut2 = new JSONObject().put("ok", false);
                    String message = th.getMessage();
                    if (message == null) {
                        message = "Action failed";
                    }
                    jSONObjectPut = jSONObjectPut2.put("error", message);
                }
                if (jSONObjectPut.optBoolean("ok", false) && jSONObjectPut.has("data")) {
                    n0.m = jSONObjectPut.getJSONObject("data");
                    n0 n0Var = n0.a;
                    n0.f();
                }
                function1.invoke(jSONObjectPut);
                return;
            case 1:
                t5 t5Var = (t5) this.b;
                p4 p4Var = (p4) this.c;
                TextView textView = (TextView) this.d;
                MainActivity mainActivity = (MainActivity) this.e;
                MainActivity.C0 = true;
                MainActivity.D0 = t5Var.a;
                Object obj = p4Var.a;
                if (obj == null) {
                    a1.m("authBtn");
                    throw null;
                }
                ((Button) obj).setEnabled(false);
                Object obj2 = p4Var.a;
                if (obj2 == null) {
                    a1.m("authBtn");
                    throw null;
                }
                ((Button) obj2).setAlpha(0.5f);
                textView.setTextColor(Color.rgb(255, 110, 130));
                textView.setText("DEVICE BANNED");
                mainActivity.Q0(t5Var.a);
                return;
            case 2:
                boolean z = MainActivity.z0;
                p4 p4Var2 = (p4) this.b;
                Object obj3 = p4Var2.a;
                if (obj3 == null) {
                    a1.m("authBtn");
                    throw null;
                }
                ((Button) obj3).setEnabled(true);
                Object obj4 = p4Var2.a;
                if (obj4 == null) {
                    a1.m("authBtn");
                    throw null;
                }
                ((Button) obj4).setAlpha(1.0f);
                int iRgb = Color.rgb(255, 110, 130);
                TextView textView2 = (TextView) this.d;
                textView2.setTextColor(iRgb);
                String str2 = (String) this.c;
                textView2.setText(str2);
                ((MainActivity) this.e).T0(str2);
                return;
            default:
                boolean z2 = MainActivity.z0;
                boolean z3 = ((m4) this.c).a;
                ((MainActivity) this.b).d1((String) ((p4) this.d).a, (String) ((p4) this.e).a, z3);
                return;
        }
    }

    public /* synthetic */ h0(p4 p4Var, TextView textView, String str, MainActivity mainActivity) {
        this.a = 2;
        this.b = p4Var;
        this.d = textView;
        this.c = str;
        this.e = mainActivity;
    }
}
