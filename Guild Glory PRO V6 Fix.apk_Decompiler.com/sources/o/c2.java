package o;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.view.View;
import android.widget.Toast;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class c2 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ String c;

    public /* synthetic */ c2(MainActivity mainActivity, String str, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = str;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        int i = 0;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                MainActivity mainActivity = this.b;
                Object systemService = mainActivity.getSystemService("clipboard");
                a1.e("null cannot be cast to non-null type android.content.ClipboardManager", systemService);
                ((ClipboardManager) systemService).setPrimaryClip(ClipData.newPlainText("Update Link", this.c));
                a aVar = a.a;
                Toast.makeText(mainActivity, a.f("upd_link_copied", "Update link copied!"), 0).show();
                break;
            case 1:
                boolean z2 = MainActivity.z0;
                this.b.m0(this.c);
                break;
            case 2:
                boolean z3 = MainActivity.z0;
                String str = this.c;
                MainActivity mainActivity2 = this.b;
                mainActivity2.m0(str);
                try {
                    AlertDialog alertDialog = mainActivity2.f0;
                    if (alertDialog != null) {
                        alertDialog.dismiss();
                    }
                } catch (Throwable unused) {
                    return;
                }
                break;
            case 3:
                MainActivity mainActivity3 = this.b;
                t1 t1Var = new t1(mainActivity3, 9);
                String str2 = this.c;
                boolean z4 = MainActivity.z0;
                mainActivity3.V0(str2, "Select Your Server", t1Var);
                break;
            case 4:
                boolean z5 = MainActivity.z0;
                String str3 = this.c;
                MainActivity mainActivity4 = this.b;
                mainActivity4.getClass();
                mainActivity4.q1(new k1(mainActivity4, str3, i));
                break;
            case 5:
                MainActivity mainActivity5 = this.b;
                t1 t1Var2 = new t1(mainActivity5, 2);
                String str4 = this.c;
                boolean z6 = MainActivity.z0;
                mainActivity5.V0(str4, "Select Your Server", t1Var2);
                break;
            default:
                boolean z7 = MainActivity.z0;
                MainActivity mainActivity6 = this.b;
                Object systemService2 = mainActivity6.getSystemService("clipboard");
                a1.e("null cannot be cast to non-null type android.content.ClipboardManager", systemService2);
                String str5 = this.c;
                ((ClipboardManager) systemService2).setPrimaryClip(ClipData.newPlainText("DNS hostname", str5));
                a aVar2 = a.a;
                Toast.makeText(mainActivity6, a.g("dns_copied", str5), 0).show();
                break;
        }
    }
}
