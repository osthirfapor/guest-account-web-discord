package o;

import android.widget.Toast;
import java.util.concurrent.CompletableFuture;
import org.json.JSONException;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ long b;
    public final /* synthetic */ Object c;

    public /* synthetic */ z(Object obj, long j, int i) {
        this.a = i;
        this.c = obj;
        this.b = j;
    }

    @Override // java.lang.Runnable
    public final void run() throws JSONException {
        switch (this.a) {
            case 0:
                CompletableFuture completableFuture = (CompletableFuture) this.c;
                long j = this.b;
                if (!completableFuture.isDone()) {
                    n0.k = "Engine startup timed out after " + (j / ((long) 1000)) + "s";
                    n0.j = 10;
                    SecureRuntime.INSTANCE.resetSession();
                    completableFuture.complete(Boolean.FALSE);
                }
                break;
            default:
                boolean z = MainActivity.z0;
                MainActivity mainActivity = (MainActivity) this.c;
                if (!mainActivity.isFinishing() && !mainActivity.isDestroyed()) {
                    if (mainActivity.W()) {
                        a aVar = a.a;
                        Toast.makeText(mainActivity, a.f("perm_bg_done", "perm_bg_done"), 0).show();
                        if (MainActivity.l1() && a1.b(mainActivity.k, "Settings") && !mainActivity.l) {
                            mainActivity.B0();
                            break;
                        }
                    } else if (this.b < 450) {
                        a aVar2 = a.a;
                        mainActivity.g0(a.f("perm_bg_battery_hint", "perm_bg_battery_hint"));
                        break;
                    } else if (MainActivity.l1() && a1.b(mainActivity.k, "Settings") && !mainActivity.l) {
                        mainActivity.B0();
                        break;
                    }
                }
                break;
        }
    }
}
