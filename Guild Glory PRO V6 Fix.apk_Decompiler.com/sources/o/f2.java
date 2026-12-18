package o;

import android.app.AlertDialog;
import android.widget.Toast;
import kotlin.jvm.functions.Function0;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f2 implements Function0 {
    public final /* synthetic */ int a = 1;
    public final /* synthetic */ p4 b;
    public final /* synthetic */ MainActivity c;
    public final /* synthetic */ Object d;

    public /* synthetic */ f2(p4 p4Var, String str, MainActivity mainActivity) {
        this.b = p4Var;
        this.d = str;
        this.c = mainActivity;
    }

    @Override // kotlin.jvm.functions.Function0
    public final Object invoke() {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                Object obj = this.b.a;
                if (obj == null) {
                    a1.m("dialog");
                    throw null;
                }
                MainActivity mainActivity = this.c;
                mainActivity.getClass();
                MainActivity.A((AlertDialog) obj);
                mainActivity.q1(new z1(mainActivity, (JSONObject) this.d));
                return q6.c;
            default:
                boolean z2 = MainActivity.z0;
                Object obj2 = this.b.a;
                String str = (String) this.d;
                boolean zB = a1.b(obj2, str);
                MainActivity mainActivity2 = this.c;
                if (zB) {
                    mainActivity2.getClass();
                    mainActivity2.q1(new l1(mainActivity2, 18));
                    mainActivity2.k = "Team";
                    mainActivity2.B0();
                } else {
                    a aVar = a.a;
                    Toast.makeText(mainActivity2, a.g("imp_switch_srv_toast", str), 0).show();
                }
                return q6.c;
        }
    }

    public /* synthetic */ f2(MainActivity mainActivity, p4 p4Var, JSONObject jSONObject) {
        this.c = mainActivity;
        this.b = p4Var;
        this.d = jSONObject;
    }
}
