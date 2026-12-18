package o;

import android.widget.Toast;
import kotlin.jvm.functions.Function1;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class o1 implements Function1 {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ String c;

    public /* synthetic */ o1(MainActivity mainActivity, String str, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = str;
    }

    @Override // kotlin.jvm.functions.Function1
    public final Object invoke(Object obj) {
        switch (this.a) {
            case 0:
                MainActivity mainActivity = this.b;
                String str = this.c;
                JSONObject jSONObject = (JSONObject) obj;
                boolean z = MainActivity.z0;
                a1.g("res", jSONObject);
                if (jSONObject.optBoolean("ok", false)) {
                    mainActivity.B0();
                } else {
                    mainActivity.getClass();
                    n0 n0Var = n0.a;
                    if (n0.m.isNull("running_team_id") && n0.i <= 0) {
                        boolean z2 = BotForegroundService.j;
                        q6.b(mainActivity);
                    }
                    if (jSONObject.optBoolean("invalid_guild", false)) {
                        String strOptString = jSONObject.optString("error", "");
                        a1.f("optString(...)", strOptString);
                        mainActivity.S0(str, strOptString);
                    } else if (!mainActivity.Q(jSONObject)) {
                        Toast.makeText(mainActivity, jSONObject.optString("error", "Re-send failed"), 1).show();
                    }
                }
                break;
            default:
                MainActivity mainActivity2 = this.b;
                String str2 = this.c;
                JSONObject jSONObject2 = (JSONObject) obj;
                boolean z3 = MainActivity.z0;
                a1.g("res", jSONObject2);
                if (!jSONObject2.optBoolean("ok", false)) {
                    mainActivity2.getClass();
                    n0 n0Var2 = n0.a;
                    if (n0.m.isNull("running_team_id") && n0.i <= 0) {
                        boolean z4 = BotForegroundService.j;
                        q6.b(mainActivity2);
                    }
                    if (jSONObject2.optBoolean("invalid_guild", false)) {
                        a1.d(str2);
                        String strOptString2 = jSONObject2.optString("error", "");
                        a1.f("optString(...)", strOptString2);
                        mainActivity2.S0(str2, strOptString2);
                    } else if (jSONObject2.optInt("cooldown_sec", 0) > 0) {
                        mainActivity2.U = (((long) jSONObject2.optInt("cooldown_sec", 0)) * 1000) + System.currentTimeMillis();
                        mainActivity2.m1();
                        Toast.makeText(mainActivity2, jSONObject2.optString("error", "Please wait for cooldown"), 0).show();
                    } else if (!mainActivity2.Q(jSONObject2)) {
                        a aVar = a.a;
                        Toast.makeText(mainActivity2, jSONObject2.optString("error", a.f("home_auto_create_failed", "Auto-create failed")), 1).show();
                        mainActivity2.R0(true);
                    }
                }
                break;
        }
        return q6.c;
    }
}
