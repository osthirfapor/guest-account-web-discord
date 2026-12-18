package o;

import android.app.AlertDialog;
import android.text.method.PasswordTransformationMethod;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.TextView;
import java.io.Serializable;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a2 implements View.OnClickListener {
    public final /* synthetic */ int a = 2;
    public final /* synthetic */ Object b;
    public final /* synthetic */ MainActivity c;
    public final /* synthetic */ Serializable d;
    public final /* synthetic */ TextView e;

    public /* synthetic */ a2(String str, MainActivity mainActivity, p4 p4Var, Button button) {
        this.b = str;
        this.c = mainActivity;
        this.d = p4Var;
        this.e = button;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) throws JSONException {
        String str;
        String str2;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                p4 p4Var = (p4) this.d;
                String str3 = (String) p4Var.a;
                a aVar = a.a;
                String strF = a.f("srv_choose_guild", "Choose Guild Server");
                TextView textView = (TextView) this.b;
                TextView textView2 = this.e;
                MainActivity mainActivity = this.c;
                mainActivity.V0(str3, strF, new f0(p4Var, textView, mainActivity, textView2, 3));
                return;
            case 1:
                boolean z2 = MainActivity.z0;
                m4 m4Var = (m4) this.d;
                m4Var.a = !m4Var.a;
                EditText editText = (EditText) this.e;
                int selectionEnd = editText.getSelectionEnd();
                int i = selectionEnd >= 0 ? selectionEnd : 0;
                editText.setTransformationMethod(m4Var.a ? null : PasswordTransformationMethod.getInstance());
                int length = editText.getText().length();
                if (i > length) {
                    i = length;
                }
                editText.setSelection(i);
                if (m4Var.a) {
                    a aVar2 = a.a;
                    str = "gate_hide";
                    str2 = "Hide";
                } else {
                    a aVar3 = a.a;
                    str = "gate_show";
                    str2 = "Show";
                }
                String strF2 = a.f(str, str2);
                TextView textView3 = (TextView) this.b;
                textView3.setText(strF2);
                boolean z3 = m4Var.a;
                MainActivity mainActivity2 = this.c;
                textView3.setTextColor(z3 ? mainActivity2.c : mainActivity2.e);
                return;
            default:
                boolean z4 = MainActivity.z0;
                String str4 = (String) this.b;
                boolean z5 = e6.z(str4);
                p4 p4Var2 = (p4) this.d;
                MainActivity mainActivity3 = this.c;
                if (!z5) {
                    Button button = (Button) this.e;
                    button.setEnabled(false);
                    button.setAlpha(0.6f);
                    JSONObject jSONObjectPut = new JSONObject().put("guild_id", str4);
                    a1.f("put(...)", jSONObjectPut);
                    mainActivity3.q("delete_guild", jSONObjectPut, new f0(mainActivity3, str4, p4Var2, (Object) button, 1));
                    return;
                }
                Object obj = p4Var2.a;
                if (obj == null) {
                    a1.m("dlg");
                    throw null;
                }
                mainActivity3.getClass();
                MainActivity.A((AlertDialog) obj);
                mainActivity3.B0();
                mainActivity3.g.postDelayed(new r1(mainActivity3, 4), 150L);
                return;
        }
    }

    public /* synthetic */ a2(m4 m4Var, EditText editText, TextView textView, MainActivity mainActivity) {
        this.d = m4Var;
        this.e = editText;
        this.b = textView;
        this.c = mainActivity;
    }

    public /* synthetic */ a2(MainActivity mainActivity, p4 p4Var, TextView textView, TextView textView2) {
        this.c = mainActivity;
        this.d = p4Var;
        this.b = textView;
        this.e = textView2;
    }
}
