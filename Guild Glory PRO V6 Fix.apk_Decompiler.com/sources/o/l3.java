package o;

import android.app.AlertDialog;
import android.view.View;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l3 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ p4 c;
    public final /* synthetic */ JSONObject d;

    public /* synthetic */ l3(MainActivity mainActivity, p4 p4Var, JSONObject jSONObject, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = p4Var;
        this.d = jSONObject;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                Object obj = this.c.a;
                if (obj == null) {
                    a1.m("dialog");
                    throw null;
                }
                MainActivity mainActivity = this.b;
                mainActivity.getClass();
                MainActivity.A((AlertDialog) obj);
                mainActivity.s(this.d);
                return;
            default:
                boolean z2 = MainActivity.z0;
                Object obj2 = this.c.a;
                if (obj2 == null) {
                    a1.m("dlg");
                    throw null;
                }
                MainActivity mainActivity2 = this.b;
                mainActivity2.getClass();
                MainActivity.A((AlertDialog) obj2);
                mainActivity2.p0 = null;
                mainActivity2.s(this.d);
                return;
        }
    }
}
