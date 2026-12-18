package o;

import android.app.AlertDialog;
import android.content.Context;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f0 implements Function2, Function1 {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;

    public /* synthetic */ f0(Object obj, Object obj2, Object obj3, Object obj4, int i) {
        this.a = i;
        this.c = obj;
        this.d = obj2;
        this.b = obj3;
        this.e = obj4;
    }

    @Override // kotlin.jvm.functions.Function1
    public Object invoke(Object obj) {
        switch (this.a) {
            case 1:
                JSONObject jSONObject = (JSONObject) obj;
                boolean z = MainActivity.z0;
                a1.g("res", jSONObject);
                MainActivity mainActivity = (MainActivity) this.c;
                if (!mainActivity.isFinishing() && !mainActivity.isDestroyed()) {
                    if (jSONObject.optBoolean("ok", false)) {
                        if (a1.b(mainActivity.K().getString("sched_guild_id", ""), (String) this.b)) {
                            mainActivity.K().edit().remove("sched_guild_id").remove("sched_team_id").putBoolean("sched_enabled", false).apply();
                        }
                        mainActivity.M0(-1);
                        Object obj2 = ((p4) this.d).a;
                        if (obj2 == null) {
                            a1.m("dlg");
                            throw null;
                        }
                        MainActivity.A((AlertDialog) obj2);
                        mainActivity.p0 = null;
                        a aVar = a.a;
                        Toast.makeText(mainActivity, a.f("guild_invalid_deleted", "Invalid guild deleted. Create a new guild."), 0).show();
                        mainActivity.B0();
                        mainActivity.g.postDelayed(new r1(mainActivity, 6), 150L);
                    } else {
                        Button button = (Button) this.e;
                        button.setEnabled(true);
                        button.setAlpha(1.0f);
                        Toast.makeText(mainActivity, jSONObject.optString("error", "Delete failed"), 1).show();
                    }
                }
                return q6.c;
            case 2:
                EditText editText = (EditText) this.c;
                MainActivity mainActivity2 = (MainActivity) this.d;
                String str = (String) this.b;
                p4 p4Var = (p4) this.e;
                JSONObject jSONObject2 = (JSONObject) obj;
                boolean z2 = MainActivity.z0;
                a1.g("res", jSONObject2);
                if (jSONObject2.optBoolean("ok", false)) {
                    editText.getText().clear();
                    mainActivity2.k = "Team";
                    mainActivity2.B0();
                } else {
                    mainActivity2.getClass();
                    n0 n0Var = n0.a;
                    if (n0.m.isNull("running_team_id") && n0.i <= 0) {
                        boolean z3 = BotForegroundService.j;
                        q6.b(mainActivity2);
                    }
                    if (jSONObject2.optBoolean("invalid_guild", false)) {
                        a1.d(str);
                        String strOptString = jSONObject2.optString("error", "");
                        a1.f("optString(...)", strOptString);
                        mainActivity2.S0(str, strOptString);
                    } else if (jSONObject2.optInt("cooldown_sec", 0) > 0) {
                        mainActivity2.U = (((long) jSONObject2.optInt("cooldown_sec", 0)) * 1000) + System.currentTimeMillis();
                        mainActivity2.m1();
                        ((Function0) p4Var.a).invoke();
                        Toast.makeText(mainActivity2, jSONObject2.optString("error", "Wait for cooldown"), 0).show();
                    } else if (!mainActivity2.Q(jSONObject2)) {
                        Toast.makeText(mainActivity2, jSONObject2.optString("error", "Error"), 1).show();
                        mainActivity2.R0(true);
                    }
                }
                return q6.c;
            case 3:
                String str2 = (String) obj;
                boolean z4 = MainActivity.z0;
                a1.g("picked", str2);
                p4 p4Var2 = (p4) this.c;
                p4Var2.a = str2;
                MainActivity mainActivity3 = (MainActivity) this.b;
                ((TextView) this.d).setText(mainActivity3.K0(str2));
                CharSequence charSequence = (CharSequence) p4Var2.a;
                TextView textView = (TextView) this.e;
                textView.setText(charSequence);
                textView.setBackground(mainActivity3.p(mainActivity3.J0((String) p4Var2.a), 8));
                return q6.c;
            default:
                JSONObject jSONObject3 = (JSONObject) obj;
                boolean z5 = MainActivity.z0;
                a1.g("res", jSONObject3);
                MainActivity mainActivity4 = (MainActivity) this.c;
                if (!mainActivity4.isFinishing() && !mainActivity4.isDestroyed()) {
                    if (jSONObject3.optBoolean("ok", false)) {
                        if (a1.b(mainActivity4.K().getString("sched_guild_id", ""), (String) this.b)) {
                            mainActivity4.K().edit().remove("sched_guild_id").remove("sched_team_id").putBoolean("sched_enabled", false).apply();
                        }
                        mainActivity4.M0(-1);
                        Object obj3 = ((p4) this.d).a;
                        if (obj3 == null) {
                            a1.m("dialog");
                            throw null;
                        }
                        MainActivity.A((AlertDialog) obj3);
                        a aVar2 = a.a;
                        Toast.makeText(mainActivity4, a.g("guild_del_toast", (String) this.e), 0).show();
                        mainActivity4.B0();
                    } else {
                        Toast.makeText(mainActivity4, jSONObject3.optString("error", "Delete failed"), 1).show();
                    }
                }
                return q6.c;
        }
    }

    public /* synthetic */ f0(MainActivity mainActivity, String str, p4 p4Var, Object obj, int i) {
        this.a = i;
        this.c = mainActivity;
        this.b = str;
        this.d = p4Var;
        this.e = obj;
    }

    @Override // kotlin.jvm.functions.Function2
    public Object invoke(Object obj, Object obj2) throws JSONException {
        boolean zBooleanValue = ((Boolean) obj).booleanValue();
        String str = (String) obj2;
        Function1 function1 = (Function1) this.c;
        if (!zBooleanValue) {
            JSONObject jSONObjectPut = new JSONObject().put("ok", false);
            if (str == null) {
                str = "Engine not ready";
            }
            JSONObject jSONObjectPut2 = jSONObjectPut.put("error", str);
            a1.f("put(...)", jSONObjectPut2);
            function1.invoke(jSONObjectPut2);
        } else {
            n0.b.execute(new h0((Context) this.d, (String) this.b, (JSONObject) this.e, function1, 0));
        }
        return q6.c;
    }
}
