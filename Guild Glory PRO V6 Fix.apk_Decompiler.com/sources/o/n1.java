package o;

import android.app.AlertDialog;
import android.graphics.Color;
import android.widget.TextView;
import kotlin.jvm.functions.Function1;
import org.json.JSONArray;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n1 implements Function1 {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ Object c;

    public /* synthetic */ n1(TextView textView, MainActivity mainActivity) {
        this.a = 0;
        this.c = textView;
        this.b = mainActivity;
    }

    @Override // kotlin.jvm.functions.Function1
    public final Object invoke(Object obj) {
        JSONObject jSONObject = (JSONObject) obj;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                a1.g("res", jSONObject);
                StringBuilder sb = new StringBuilder();
                JSONArray jSONArrayOptJSONArray = jSONObject.optJSONArray("modules");
                if (jSONArrayOptJSONArray != null) {
                    sb.append("Device Python Packages:\n");
                    int length = jSONArrayOptJSONArray.length();
                    for (int i = 0; i < length; i++) {
                        JSONObject jSONObjectOptJSONObject = jSONArrayOptJSONArray.optJSONObject(i);
                        if (jSONObjectOptJSONObject != null) {
                            String str = jSONObjectOptJSONObject.optBoolean("installed", false) ? "OK" : "MISSING";
                            String strOptString = jSONObjectOptJSONObject.optString("version", "");
                            String strOptString2 = jSONObjectOptJSONObject.optString("name");
                            a1.d(strOptString);
                            sb.append("• " + strOptString2 + " [" + str + "] " + (strOptString.length() > 0 ? "v".concat(strOptString) : "") + "\n");
                        }
                    }
                }
                boolean zOptBoolean = jSONObject.optBoolean("ram_only", false);
                int iOptInt = jSONObject.optInt("ram_count", 0);
                JSONArray jSONArrayOptJSONArray2 = jSONObject.optJSONArray("disk_leaks");
                int length2 = jSONArrayOptJSONArray2 != null ? jSONArrayOptJSONArray2.length() : 0;
                sb.append("\nEngine Execution:\n");
                sb.append("• " + iOptInt + " encrypted modules loaded in <ram>\n");
                sb.append("• 100% RAM Only: " + (zOptBoolean ? "YES" : "CHECK") + " (disk .py files: " + length2 + ")");
                String string = sb.toString();
                a1.f("toString(...)", string);
                String string2 = e6.F(string).toString();
                TextView textView = (TextView) this.c;
                textView.setText(string2);
                textView.setTextColor(zOptBoolean ? Color.rgb(52, 227, 154) : this.b.d);
                return q6.c;
            case 1:
                boolean z2 = MainActivity.z0;
                a1.g("res", jSONObject);
                this.b.g.post(new j0((Function1) this.c, jSONObject, 7));
                return q6.c;
            default:
                boolean z3 = MainActivity.z0;
                a1.g("it", jSONObject);
                MainActivity mainActivity = this.b;
                if (!mainActivity.isFinishing() && !mainActivity.isDestroyed()) {
                    mainActivity.M0(-1);
                    Object obj2 = ((p4) this.c).a;
                    if (obj2 == null) {
                        a1.m("dialog");
                        throw null;
                    }
                    MainActivity.A((AlertDialog) obj2);
                    mainActivity.B0();
                }
                return q6.c;
        }
    }

    public /* synthetic */ n1(MainActivity mainActivity, Object obj, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = obj;
    }
}
