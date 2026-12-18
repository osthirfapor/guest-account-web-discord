package o;

import android.app.AlertDialog;
import android.content.DialogInterface;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j1 implements DialogInterface.OnDismissListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ p4 c;

    public /* synthetic */ j1(MainActivity mainActivity, p4 p4Var, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = p4Var;
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        switch (this.a) {
            case 0:
                MainActivity mainActivity = this.b;
                AlertDialog alertDialog = mainActivity.g0;
                Object obj = this.c.a;
                if (obj == null) {
                    a1.m("dialog");
                    throw null;
                }
                if (alertDialog == ((AlertDialog) obj)) {
                    mainActivity.g0 = null;
                    return;
                }
                return;
            case 1:
                MainActivity mainActivity2 = this.b;
                AlertDialog alertDialog2 = mainActivity2.n0;
                Object obj2 = this.c.a;
                if (obj2 == null) {
                    a1.m("dlg");
                    throw null;
                }
                if (alertDialog2 == ((AlertDialog) obj2)) {
                    mainActivity2.n0 = null;
                    return;
                }
                return;
            case 2:
                MainActivity mainActivity3 = this.b;
                p4 p4Var = this.c;
                AlertDialog alertDialog3 = mainActivity3.h0;
                Object obj3 = p4Var.a;
                if (obj3 == null) {
                    a1.m("dialog");
                    throw null;
                }
                if (alertDialog3 == ((AlertDialog) obj3)) {
                    mainActivity3.h0 = null;
                }
                if (!mainActivity3.c0 || MainActivity.E0) {
                    return;
                }
                mainActivity3.g.postDelayed(new r1(mainActivity3, 5), 400L);
                return;
            default:
                MainActivity mainActivity4 = this.b;
                AlertDialog alertDialog4 = mainActivity4.p0;
                Object obj4 = this.c.a;
                if (obj4 == null) {
                    a1.m("dlg");
                    throw null;
                }
                if (alertDialog4 == ((AlertDialog) obj4)) {
                    mainActivity4.p0 = null;
                    return;
                }
                return;
        }
    }
}
