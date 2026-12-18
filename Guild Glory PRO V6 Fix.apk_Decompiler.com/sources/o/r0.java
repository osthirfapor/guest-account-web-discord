package o;

import android.widget.Toast;
import kotlin.jvm.functions.Function1;
import org.json.JSONObject;
import studio.guild.preview.FloatingOverlayService;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r0 implements Function1 {
    public final /* synthetic */ int a;
    public final /* synthetic */ FloatingOverlayService b;

    public /* synthetic */ r0(FloatingOverlayService floatingOverlayService, int i) {
        this.a = i;
        this.b = floatingOverlayService;
    }

    @Override // kotlin.jvm.functions.Function1
    public final Object invoke(Object obj) {
        final int i = 1;
        final JSONObject jSONObject = (JSONObject) obj;
        switch (this.a) {
            case 0:
                boolean z = FloatingOverlayService.x;
                a1.g("res", jSONObject);
                final FloatingOverlayService floatingOverlayService = this.b;
                floatingOverlayService.f4o.post(new Runnable() { // from class: o.q0
                    @Override // java.lang.Runnable
                    public final void run() {
                        switch (i) {
                            case 0:
                                JSONObject jSONObject2 = jSONObject;
                                FloatingOverlayService floatingOverlayService2 = floatingOverlayService;
                                boolean z2 = FloatingOverlayService.x;
                                if (!jSONObject2.optBoolean("ok", false)) {
                                    String strOptString = jSONObject2.optString("error", "");
                                    a1.d(strOptString);
                                    if (!e6.z(strOptString)) {
                                        Toast.makeText(floatingOverlayService2.getApplicationContext(), strOptString, 0).show();
                                    }
                                }
                                if (FloatingOverlayService.x) {
                                    floatingOverlayService2.n();
                                }
                                break;
                            default:
                                JSONObject jSONObject3 = jSONObject;
                                FloatingOverlayService floatingOverlayService3 = floatingOverlayService;
                                boolean z3 = FloatingOverlayService.x;
                                if (!jSONObject3.optBoolean("ok", false) && !jSONObject3.optBoolean("aborted", false)) {
                                    Toast.makeText(floatingOverlayService3.getApplicationContext(), jSONObject3.optString("error", "Start failed"), 1).show();
                                }
                                if (FloatingOverlayService.x) {
                                    floatingOverlayService3.n();
                                }
                                break;
                        }
                    }
                });
                break;
            case 1:
                boolean z2 = FloatingOverlayService.x;
                a1.g("res", jSONObject);
                final FloatingOverlayService floatingOverlayService2 = this.b;
                final int i2 = 0;
                floatingOverlayService2.f4o.post(new Runnable() { // from class: o.q0
                    @Override // java.lang.Runnable
                    public final void run() {
                        switch (i2) {
                            case 0:
                                JSONObject jSONObject2 = jSONObject;
                                FloatingOverlayService floatingOverlayService3 = floatingOverlayService2;
                                boolean z3 = FloatingOverlayService.x;
                                if (!jSONObject2.optBoolean("ok", false)) {
                                    String strOptString = jSONObject2.optString("error", "");
                                    a1.d(strOptString);
                                    if (!e6.z(strOptString)) {
                                        Toast.makeText(floatingOverlayService3.getApplicationContext(), strOptString, 0).show();
                                    }
                                }
                                if (FloatingOverlayService.x) {
                                    floatingOverlayService3.n();
                                }
                                break;
                            default:
                                JSONObject jSONObject3 = jSONObject;
                                FloatingOverlayService floatingOverlayService4 = floatingOverlayService2;
                                boolean z4 = FloatingOverlayService.x;
                                if (!jSONObject3.optBoolean("ok", false) && !jSONObject3.optBoolean("aborted", false)) {
                                    Toast.makeText(floatingOverlayService4.getApplicationContext(), jSONObject3.optString("error", "Start failed"), 1).show();
                                }
                                if (FloatingOverlayService.x) {
                                    floatingOverlayService4.n();
                                }
                                break;
                        }
                    }
                });
                break;
            default:
                a1.g("it", jSONObject);
                FloatingOverlayService floatingOverlayService3 = this.b;
                floatingOverlayService3.f4o.post(new u0(i, floatingOverlayService3));
                break;
        }
        return q6.c;
    }
}
