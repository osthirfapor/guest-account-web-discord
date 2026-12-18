package o;

import android.app.AlertDialog;
import android.view.KeyEvent;
import android.view.View;
import android.widget.EditText;
import android.widget.ScrollView;
import kotlin.jvm.functions.Function0;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k2 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;

    public /* synthetic */ k2(KeyEvent.Callback callback, Object obj, int i) {
        this.a = i;
        this.b = callback;
        this.c = obj;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                ((EditText) this.b).getText().clear();
                ((Function0) ((p4) this.c).a).invoke();
                return;
            case 1:
                ((MainActivity) this.b).v = false;
                ((ScrollView) this.c).fullScroll(33);
                return;
            default:
                boolean z2 = MainActivity.z0;
                Object obj = ((p4) this.c).a;
                if (obj == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj).dismiss();
                ((Function0) this.b).invoke();
                return;
        }
    }

    public /* synthetic */ k2(p4 p4Var, Function0 function0) {
        this.a = 2;
        this.c = p4Var;
        this.b = function0;
    }
}
