package o;

import android.app.AlertDialog;
import android.content.DialogInterface;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class e2 implements DialogInterface.OnDismissListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ AlertDialog c;

    public /* synthetic */ e2(MainActivity mainActivity, AlertDialog alertDialog, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = alertDialog;
    }

    @Override // android.content.DialogInterface.OnDismissListener
    public final void onDismiss(DialogInterface dialogInterface) {
        switch (this.a) {
            case 0:
                MainActivity mainActivity = this.b;
                if (mainActivity.s0 == this.c) {
                    mainActivity.s0 = null;
                }
                break;
            case 1:
                MainActivity mainActivity2 = this.b;
                if (mainActivity2.t0 == this.c) {
                    mainActivity2.t0 = null;
                }
                break;
            case 2:
                MainActivity mainActivity3 = this.b;
                if (mainActivity3.f0 == this.c) {
                    mainActivity3.f0 = null;
                }
                if (MainActivity.l1()) {
                    mainActivity3.g.postDelayed(new r1(mainActivity3, 9), 350L);
                }
                break;
            default:
                MainActivity mainActivity4 = this.b;
                if (mainActivity4.d0 == this.c) {
                    mainActivity4.d0 = null;
                }
                mainActivity4.g.postDelayed(new r1(mainActivity4, 2), 250L);
                break;
        }
    }
}
