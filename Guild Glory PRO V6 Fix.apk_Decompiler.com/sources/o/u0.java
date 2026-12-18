package o;

import android.content.Context;
import android.os.Handler;
import android.widget.LinearLayout;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;
import studio.guild.preview.SecureSessionStore;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class u0 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;

    public /* synthetic */ u0(int i, Object obj) {
        this.a = i;
        this.b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        String str;
        switch (this.a) {
            case 0:
                boolean z = FloatingOverlayService.x;
                SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                FloatingOverlayService floatingOverlayService = (FloatingOverlayService) this.b;
                Context applicationContext = floatingOverlayService.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext);
                a5 a5VarVerifyActionWithServer = secureRuntime.verifyActionWithServer(applicationContext);
                boolean z2 = a5VarVerifyActionWithServer instanceof v4;
                Handler handler = floatingOverlayService.f4o;
                if (!z2 && !(a5VarVerifyActionWithServer instanceof y4) && !(a5VarVerifyActionWithServer instanceof z4) && !(a5VarVerifyActionWithServer instanceof w4)) {
                    if (a5VarVerifyActionWithServer instanceof x4) {
                        handler.post(new j0(floatingOverlayService, (x4) a5VarVerifyActionWithServer, 3));
                        return;
                    } else {
                        if (!(a5VarVerifyActionWithServer instanceof u4)) {
                            throw new i4();
                        }
                        return;
                    }
                }
                if (z2) {
                    str = ((v4) a5VarVerifyActionWithServer).a;
                } else if (a5VarVerifyActionWithServer instanceof y4) {
                    str = ((y4) a5VarVerifyActionWithServer).b;
                } else if (a5VarVerifyActionWithServer instanceof z4) {
                    str = "App version expired or update required";
                } else {
                    str = a5VarVerifyActionWithServer instanceof w4 ? ((w4) a5VarVerifyActionWithServer).a : "Session locked";
                }
                if (a5VarVerifyActionWithServer instanceof w4) {
                    Context applicationContext2 = floatingOverlayService.getApplicationContext();
                    a1.f("getApplicationContext(...)", applicationContext2);
                    SecureSessionStore.clearSessionKey(applicationContext2);
                }
                handler.post(new j0(floatingOverlayService, str, 2));
                return;
            case 1:
                FloatingOverlayService floatingOverlayService2 = (FloatingOverlayService) this.b;
                boolean z3 = FloatingOverlayService.x;
                if (FloatingOverlayService.x) {
                    floatingOverlayService2.n();
                    return;
                }
                return;
            default:
                boolean z4 = MainActivity.z0;
                ((LinearLayout) this.b).animate().translationX(0.0f).setDuration(55L).start();
                return;
        }
    }
}
