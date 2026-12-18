package o;

import android.content.Context;
import android.content.SharedPreferences;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import org.json.JSONArray;
import org.json.JSONObject;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l0 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ int b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;

    public /* synthetic */ l0(TextView textView, String str, int i) {
        this.a = 2;
        this.c = textView;
        this.d = str;
        this.b = i;
    }

    @Override // java.lang.Runnable
    public final void run() {
        JSONArray jSONArray;
        JSONObject jSONObjectOptJSONObject;
        switch (this.a) {
            case 0:
                Context context = (Context) this.c;
                int i = this.b;
                p1 p1Var = (p1) this.d;
                try {
                    SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                    a1.d(context);
                    JSONObject jSONObjectCall$default = SecureRuntime.call$default(secureRuntime, context, "get_state", null, 4, null);
                    JSONObject jSONObjectPut = new JSONObject().put("since", i).put("limit", 250);
                    a1.f("put(...)", jSONObjectPut);
                    JSONObject jSONObjectCall = secureRuntime.call(context, "get_logs", jSONObjectPut);
                    if (jSONObjectCall$default.optBoolean("ok", false) && (jSONObjectOptJSONObject = jSONObjectCall$default.optJSONObject("data")) != null) {
                        n0.m = jSONObjectOptJSONObject;
                        n0 n0Var = n0.a;
                        n0.f();
                    }
                    if (!jSONObjectCall.optBoolean("ok", false) || (jSONArray = jSONObjectCall.optJSONArray("logs")) == null) {
                        jSONArray = new JSONArray();
                    }
                    p1Var.invoke(n0.m, jSONArray);
                    break;
                } catch (Throwable unused) {
                }
                n0.h.set(false);
                break;
            case 1:
                boolean z = FloatingOverlayService.x;
                SecureRuntime secureRuntime2 = SecureRuntime.INSTANCE;
                FloatingOverlayService floatingOverlayService = (FloatingOverlayService) this.c;
                Context applicationContext = floatingOverlayService.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext);
                floatingOverlayService.f4o.post(new p0(floatingOverlayService, secureRuntime2.verifyActionWithServer(applicationContext), this.b, (SharedPreferences) this.d, 0));
                break;
            case 2:
                boolean z2 = MainActivity.z0;
                String strSubstring = ((String) this.d).substring(0, this.b);
                a1.f("substring(...)", strSubstring);
                ((TextView) this.c).setText(strSubstring);
                break;
            default:
                boolean z3 = MainActivity.z0;
                int height = ((LinearLayout) this.c).getHeight();
                int i2 = this.b;
                if (height > i2) {
                    ScrollView scrollView = (ScrollView) this.d;
                    ViewGroup.LayoutParams layoutParams = scrollView.getLayoutParams();
                    a1.e("null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams", layoutParams);
                    LinearLayout.LayoutParams layoutParams2 = (LinearLayout.LayoutParams) layoutParams;
                    layoutParams2.height = i2;
                    scrollView.setLayoutParams(layoutParams2);
                    scrollView.requestLayout();
                }
                break;
        }
    }

    public /* synthetic */ l0(Object obj, int i, Object obj2, int i2) {
        this.a = i2;
        this.c = obj;
        this.b = i;
        this.d = obj2;
    }
}
