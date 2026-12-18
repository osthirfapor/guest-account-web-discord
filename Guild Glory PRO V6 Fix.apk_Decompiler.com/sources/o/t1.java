package o;

import android.widget.Toast;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class t1 implements Function1, Function2 {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;

    public /* synthetic */ t1(MainActivity mainActivity, int i) {
        this.a = i;
        this.b = mainActivity;
    }

    @Override // kotlin.jvm.functions.Function1
    public Object invoke(Object obj) {
        switch (this.a) {
            case 0:
                final JSONObject jSONObject = (JSONObject) obj;
                boolean z = MainActivity.z0;
                a1.g("res", jSONObject);
                final MainActivity mainActivity = this.b;
                final int i = 0;
                mainActivity.g.post(new Runnable() { // from class: o.e3
                    @Override // java.lang.Runnable
                    public final void run() {
                        switch (i) {
                            case 0:
                                boolean z2 = MainActivity.z0;
                                JSONObject jSONObject2 = jSONObject;
                                boolean zOptBoolean = jSONObject2.optBoolean("ok", false);
                                MainActivity mainActivity2 = mainActivity;
                                if (!zOptBoolean && !mainActivity2.Q(jSONObject2)) {
                                    a aVar = a.a;
                                    Toast.makeText(mainActivity2, jSONObject2.optString("error", a.f("toast_stop_failed", "Stop failed")), 1).show();
                                }
                                mainActivity2.o1();
                                break;
                            default:
                                boolean z3 = MainActivity.z0;
                                JSONObject jSONObject3 = jSONObject;
                                boolean zOptBoolean2 = jSONObject3.optBoolean("ok", false);
                                MainActivity mainActivity3 = mainActivity;
                                if (!zOptBoolean2 && !jSONObject3.optBoolean("aborted", false) && !mainActivity3.Q(jSONObject3)) {
                                    a aVar2 = a.a;
                                    Toast.makeText(mainActivity3, jSONObject3.optString("error", a.f("toast_start_failed", "Start failed")), 1).show();
                                }
                                mainActivity3.o1();
                                break;
                        }
                    }
                });
                break;
            case 1:
            default:
                String str = (String) obj;
                boolean z2 = MainActivity.z0;
                a1.g("chosen", str);
                this.b.h(str);
                break;
            case 2:
                String str2 = (String) obj;
                boolean z3 = MainActivity.z0;
                a1.g("chosen", str2);
                this.b.h(str2);
                break;
            case 3:
                boolean z4 = MainActivity.z0;
                a1.g("it", (JSONObject) obj);
                MainActivity mainActivity2 = this.b;
                mainActivity2.M0(-1);
                mainActivity2.B0();
                break;
            case 4:
                boolean z5 = MainActivity.z0;
                a1.g("it", (JSONObject) obj);
                this.b.o1();
                break;
            case 5:
                boolean z6 = MainActivity.z0;
                a1.g("it", (JSONObject) obj);
                this.b.o1();
                break;
            case 6:
                final JSONObject jSONObject2 = (JSONObject) obj;
                boolean z7 = MainActivity.z0;
                a1.g("res", jSONObject2);
                final MainActivity mainActivity3 = this.b;
                final int i2 = 1;
                mainActivity3.g.post(new Runnable() { // from class: o.e3
                    @Override // java.lang.Runnable
                    public final void run() {
                        switch (i2) {
                            case 0:
                                boolean z8 = MainActivity.z0;
                                JSONObject jSONObject3 = jSONObject2;
                                boolean zOptBoolean = jSONObject3.optBoolean("ok", false);
                                MainActivity mainActivity4 = mainActivity3;
                                if (!zOptBoolean && !mainActivity4.Q(jSONObject3)) {
                                    a aVar = a.a;
                                    Toast.makeText(mainActivity4, jSONObject3.optString("error", a.f("toast_stop_failed", "Stop failed")), 1).show();
                                }
                                mainActivity4.o1();
                                break;
                            default:
                                boolean z9 = MainActivity.z0;
                                JSONObject jSONObject4 = jSONObject2;
                                boolean zOptBoolean2 = jSONObject4.optBoolean("ok", false);
                                MainActivity mainActivity5 = mainActivity3;
                                if (!zOptBoolean2 && !jSONObject4.optBoolean("aborted", false) && !mainActivity5.Q(jSONObject4)) {
                                    a aVar2 = a.a;
                                    Toast.makeText(mainActivity5, jSONObject4.optString("error", a.f("toast_start_failed", "Start failed")), 1).show();
                                }
                                mainActivity5.o1();
                                break;
                        }
                    }
                });
                break;
            case 7:
                JSONObject jSONObject3 = (JSONObject) obj;
                boolean z8 = MainActivity.z0;
                a1.g("res", jSONObject3);
                this.b.Q(jSONObject3);
                break;
            case 8:
                boolean z9 = MainActivity.z0;
                a1.g("it", (JSONObject) obj);
                this.b.w0();
                break;
        }
        return q6.c;
    }

    @Override // kotlin.jvm.functions.Function2
    public Object invoke(Object obj, Object obj2) {
        int i = this.a;
        ((Boolean) obj).getClass();
        switch (i) {
            case 1:
                MainActivity mainActivity = this.b;
                mainActivity.g.post(new r1(mainActivity, 8));
                break;
            default:
                MainActivity mainActivity2 = this.b;
                mainActivity2.g.post(new r1(mainActivity2, 3));
                break;
        }
        return q6.c;
    }
}
