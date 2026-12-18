package o;

import android.app.AlertDialog;
import android.widget.Button;
import android.widget.Toast;
import java.io.Serializable;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f3 implements Function1, Function2 {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ MainActivity c;
    public final /* synthetic */ Serializable d;

    public /* synthetic */ f3(Button button, MainActivity mainActivity, p4 p4Var, int i) {
        this.a = i;
        this.b = button;
        this.c = mainActivity;
        this.d = p4Var;
    }

    @Override // kotlin.jvm.functions.Function1
    public Object invoke(Object obj) {
        JSONObject jSONObject = (JSONObject) obj;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                a1.g("res", jSONObject);
                Button button = (Button) this.b;
                button.setEnabled(true);
                button.setAlpha(1.0f);
                MainActivity mainActivity = this.c;
                if (!mainActivity.isFinishing() && !mainActivity.isDestroyed()) {
                    if (jSONObject.optBoolean("ok", false)) {
                        Object obj2 = ((p4) this.d).a;
                        if (obj2 == null) {
                            a1.m("dialog");
                            throw null;
                        }
                        MainActivity.A((AlertDialog) obj2);
                        mainActivity.B0();
                    } else if (!mainActivity.Q(jSONObject)) {
                        Toast.makeText(mainActivity, jSONObject.optString("error", "Error"), 0).show();
                    }
                }
                return q6.c;
            default:
                boolean z2 = MainActivity.z0;
                a1.g("res", jSONObject);
                Button button2 = (Button) this.b;
                button2.setEnabled(true);
                button2.setAlpha(1.0f);
                MainActivity mainActivity2 = this.c;
                if (!mainActivity2.isFinishing() && !mainActivity2.isDestroyed()) {
                    if (jSONObject.optBoolean("ok", false)) {
                        Object obj3 = ((p4) this.d).a;
                        if (obj3 == null) {
                            a1.m("dialog");
                            throw null;
                        }
                        MainActivity.A((AlertDialog) obj3);
                        a aVar = a.a;
                        Toast.makeText(mainActivity2, a.f("guild_updated_toast", "Guild name updated"), 0).show();
                        mainActivity2.B0();
                    } else {
                        Toast.makeText(mainActivity2, jSONObject.optString("error", "Update failed"), 1).show();
                    }
                }
                return q6.c;
        }
    }

    public /* synthetic */ f3(m4 m4Var, m4 m4Var2, MainActivity mainActivity) {
        this.a = 2;
        this.b = m4Var;
        this.d = m4Var2;
        this.c = mainActivity;
    }

    @Override // kotlin.jvm.functions.Function2
    public Object invoke(Object obj, Object obj2) {
        ((Boolean) obj).getClass();
        boolean z = MainActivity.z0;
        a1.g("<unused var>", (String) obj2);
        m4 m4Var = (m4) this.b;
        m4Var.a = true;
        MainActivity.X0(m4Var, (m4) this.d, this.c);
        return q6.c;
    }
}
