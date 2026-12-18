package o;

import android.content.Context;
import android.text.Editable;
import android.widget.EditText;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k0 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ boolean b;
    public final /* synthetic */ Context c;

    public /* synthetic */ k0(Context context, boolean z, int i) {
        this.a = i;
        this.c = context;
        this.b = z;
    }

    @Override // java.lang.Runnable
    public final void run() {
        EditText editText;
        String string;
        EditText editText2;
        Editable text;
        switch (this.a) {
            case 0:
                Context context = this.c;
                boolean z = this.b;
                try {
                    SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                    a1.d(context);
                    JSONObject jSONObjectPut = new JSONObject().put("enabled", z);
                    a1.f("put(...)", jSONObjectPut);
                    secureRuntime.call(context, "set_device_binding_mode", jSONObjectPut);
                } catch (Throwable unused) {
                    return;
                }
                break;
            default:
                boolean z2 = MainActivity.z0;
                MainActivity mainActivity = (MainActivity) this.c;
                mainActivity.getClass();
                if (MainActivity.l1() && !mainActivity.l) {
                    mainActivity.B0();
                    break;
                } else if (!MainActivity.l1() && this.b && (editText = mainActivity.i0) != null && editText.isAttachedToWindow()) {
                    EditText editText3 = mainActivity.i0;
                    if (editText3 == null || (text = editText3.getText()) == null || (string = text.toString()) == null) {
                        string = "";
                    }
                    mainActivity.G();
                    if (string.length() > 0 && (editText2 = mainActivity.i0) != null) {
                        editText2.setText(string);
                        break;
                    }
                }
                break;
        }
    }
}
