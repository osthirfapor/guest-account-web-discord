package o;

import android.content.Context;
import android.widget.Toast;
import kotlin.jvm.functions.Function0;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class w2 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ Function0 c;

    public /* synthetic */ w2(MainActivity mainActivity, Function0 function0, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = function0;
    }

    @Override // java.lang.Runnable
    public final void run() {
        final int i = 1;
        switch (this.a) {
            case 0:
                final MainActivity mainActivity = this.b;
                Function0 function0 = this.c;
                boolean z = MainActivity.z0;
                m4 m4Var = new m4();
                m4Var.a = MainActivity.A0;
                p4 p4Var = new p4();
                p4Var.a = MainActivity.B0;
                final p4 p4Var2 = new p4();
                p4 p4Var3 = new p4();
                final p4 p4Var4 = new p4();
                SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                Context applicationContext = mainActivity.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext);
                a5 a5VarVerifyActionWithServer = secureRuntime.verifyActionWithServer(applicationContext);
                if (a5VarVerifyActionWithServer instanceof v4) {
                    MainActivity.C0 = true;
                    v4 v4Var = (v4) a5VarVerifyActionWithServer;
                    MainActivity.D0 = v4Var.a;
                    p4Var2.a = v4Var.a;
                } else if (a5VarVerifyActionWithServer instanceof y4) {
                    MainActivity.C0 = true;
                    MainActivity.D0 = "Integrity violation: " + ((y4) a5VarVerifyActionWithServer).b;
                    p4Var2.a = MainActivity.D0;
                } else if (a5VarVerifyActionWithServer instanceof z4) {
                    m4Var.a = true;
                    String strTgChannelUrl = ((z4) a5VarVerifyActionWithServer).b;
                    if (e6.z(strTgChannelUrl)) {
                        Context applicationContext2 = mainActivity.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext2);
                        strTgChannelUrl = SecureRuntime.tgChannelUrl(applicationContext2);
                    }
                    p4Var.a = strTgChannelUrl;
                    MainActivity.A0 = true;
                    MainActivity.B0 = (String) p4Var.a;
                } else if (a5VarVerifyActionWithServer instanceof w4) {
                    String strF = ((w4) a5VarVerifyActionWithServer).a;
                    if (e6.z(strF)) {
                        a aVar = a.a;
                        strF = a.f("gate_key_expired", "ERROR: LICENSE EXPIRED OR REVOKED");
                    }
                    p4Var3.a = strF;
                } else if (!(a5VarVerifyActionWithServer instanceof u4)) {
                    if (!(a5VarVerifyActionWithServer instanceof x4)) {
                        throw new i4();
                    }
                    String str = ((x4) a5VarVerifyActionWithServer).a;
                    p4Var4.a = e6.z(str) ? "Key Server verification failed" : str;
                }
                if (p4Var2.a != null) {
                    final int i2 = 0;
                    mainActivity.g.post(new Runnable() { // from class: o.b3
                        @Override // java.lang.Runnable
                        public final void run() {
                            switch (i2) {
                                case 0:
                                    MainActivity mainActivity2 = mainActivity;
                                    p4 p4Var5 = p4Var2;
                                    boolean z2 = MainActivity.z0;
                                    n0 n0Var = n0.a;
                                    Context applicationContext3 = mainActivity2.getApplicationContext();
                                    a1.f("getApplicationContext(...)", applicationContext3);
                                    n0.i(applicationContext3, null);
                                    boolean z3 = BotForegroundService.j;
                                    q6.b(mainActivity2);
                                    MainActivity.z0 = false;
                                    mainActivity2.G();
                                    mainActivity2.Q0((String) p4Var5.a);
                                    break;
                                default:
                                    boolean z4 = MainActivity.z0;
                                    MainActivity mainActivity3 = mainActivity;
                                    if (!mainActivity3.isFinishing() && !mainActivity3.isDestroyed()) {
                                        Toast.makeText(mainActivity3, (CharSequence) p4Var2.a, 1).show();
                                        break;
                                    }
                                    break;
                            }
                        }
                    });
                    return;
                } else if (m4Var.a || p4Var3.a != null) {
                    mainActivity.g.post(new h0(mainActivity, m4Var, p4Var, p4Var3, 3));
                    return;
                } else if (p4Var4.a != null) {
                    mainActivity.g.post(new Runnable() { // from class: o.b3
                        @Override // java.lang.Runnable
                        public final void run() {
                            switch (i) {
                                case 0:
                                    MainActivity mainActivity2 = mainActivity;
                                    p4 p4Var5 = p4Var4;
                                    boolean z2 = MainActivity.z0;
                                    n0 n0Var = n0.a;
                                    Context applicationContext3 = mainActivity2.getApplicationContext();
                                    a1.f("getApplicationContext(...)", applicationContext3);
                                    n0.i(applicationContext3, null);
                                    boolean z3 = BotForegroundService.j;
                                    q6.b(mainActivity2);
                                    MainActivity.z0 = false;
                                    mainActivity2.G();
                                    mainActivity2.Q0((String) p4Var5.a);
                                    break;
                                default:
                                    boolean z4 = MainActivity.z0;
                                    MainActivity mainActivity3 = mainActivity;
                                    if (!mainActivity3.isFinishing() && !mainActivity3.isDestroyed()) {
                                        Toast.makeText(mainActivity3, (CharSequence) p4Var4.a, 1).show();
                                        break;
                                    }
                                    break;
                            }
                        }
                    });
                    return;
                } else {
                    mainActivity.g.post(new w2(mainActivity, function0, i));
                    return;
                }
            case 1:
                boolean z2 = MainActivity.z0;
                MainActivity mainActivity2 = this.b;
                if (mainActivity2.isFinishing() || mainActivity2.isDestroyed() || !MainActivity.l1()) {
                    return;
                }
                this.c.invoke();
                return;
            default:
                final MainActivity mainActivity3 = this.b;
                final Function0 function1 = this.c;
                boolean z3 = MainActivity.z0;
                m4 m4Var2 = new m4();
                m4Var2.a = MainActivity.A0;
                p4 p4Var5 = new p4();
                p4Var5.a = MainActivity.B0;
                final p4 p4Var6 = new p4();
                p4 p4Var7 = new p4();
                final p4 p4Var8 = new p4();
                SecureRuntime secureRuntime2 = SecureRuntime.INSTANCE;
                Context applicationContext3 = mainActivity3.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext3);
                a5 a5VarVerifyActionWithServer2 = secureRuntime2.verifyActionWithServer(applicationContext3);
                if (a5VarVerifyActionWithServer2 instanceof v4) {
                    MainActivity.C0 = true;
                    v4 v4Var2 = (v4) a5VarVerifyActionWithServer2;
                    MainActivity.D0 = v4Var2.a;
                    p4Var6.a = v4Var2.a;
                } else if (a5VarVerifyActionWithServer2 instanceof y4) {
                    MainActivity.C0 = true;
                    MainActivity.D0 = "Integrity violation: " + ((y4) a5VarVerifyActionWithServer2).b;
                    p4Var6.a = MainActivity.D0;
                } else if (a5VarVerifyActionWithServer2 instanceof z4) {
                    m4Var2.a = true;
                    String strTgChannelUrl2 = ((z4) a5VarVerifyActionWithServer2).b;
                    if (e6.z(strTgChannelUrl2)) {
                        Context applicationContext4 = mainActivity3.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext4);
                        strTgChannelUrl2 = SecureRuntime.tgChannelUrl(applicationContext4);
                    }
                    p4Var5.a = strTgChannelUrl2;
                    MainActivity.A0 = true;
                    MainActivity.B0 = (String) p4Var5.a;
                } else if (a5VarVerifyActionWithServer2 instanceof w4) {
                    String strF2 = ((w4) a5VarVerifyActionWithServer2).a;
                    if (e6.z(strF2)) {
                        a aVar2 = a.a;
                        strF2 = a.f("gate_key_expired", "ERROR: LICENSE EXPIRED OR REVOKED");
                    }
                    p4Var7.a = strF2;
                } else if (!(a5VarVerifyActionWithServer2 instanceof u4)) {
                    if (!(a5VarVerifyActionWithServer2 instanceof x4)) {
                        throw new i4();
                    }
                    String str2 = ((x4) a5VarVerifyActionWithServer2).a;
                    p4Var8.a = e6.z(str2) ? "Key Server verification failed" : str2;
                }
                if (p4Var6.a != null) {
                    final int i3 = 0;
                    mainActivity3.g.post(new Runnable() { // from class: o.m3
                        @Override // java.lang.Runnable
                        public final void run() {
                            switch (i3) {
                                case 0:
                                    MainActivity mainActivity4 = mainActivity3;
                                    p4 p4Var9 = p4Var6;
                                    Function0 function2 = function1;
                                    boolean z4 = MainActivity.z0;
                                    n0 n0Var = n0.a;
                                    Context applicationContext5 = mainActivity4.getApplicationContext();
                                    a1.f("getApplicationContext(...)", applicationContext5);
                                    n0.i(applicationContext5, null);
                                    boolean z5 = BotForegroundService.j;
                                    q6.b(mainActivity4);
                                    MainActivity.z0 = false;
                                    mainActivity4.G();
                                    mainActivity4.Q0((String) p4Var9.a);
                                    if (function2 != null) {
                                        function2.invoke();
                                    }
                                    break;
                                default:
                                    boolean z6 = MainActivity.z0;
                                    MainActivity mainActivity5 = mainActivity3;
                                    if (!mainActivity5.isFinishing() && !mainActivity5.isDestroyed()) {
                                        Toast.makeText(mainActivity5, (CharSequence) p4Var6.a, 0).show();
                                    }
                                    Function0 function3 = function1;
                                    if (function3 != null) {
                                        function3.invoke();
                                    }
                                    break;
                            }
                        }
                    });
                    return;
                } else if (m4Var2.a || p4Var7.a != null) {
                    mainActivity3.g.post(new n3(mainActivity3, m4Var2, p4Var5, p4Var7, function1));
                    return;
                } else {
                    if (p4Var8.a != null) {
                        mainActivity3.g.post(new Runnable() { // from class: o.m3
                            @Override // java.lang.Runnable
                            public final void run() {
                                switch (i) {
                                    case 0:
                                        MainActivity mainActivity4 = mainActivity3;
                                        p4 p4Var9 = p4Var8;
                                        Function0 function2 = function1;
                                        boolean z4 = MainActivity.z0;
                                        n0 n0Var = n0.a;
                                        Context applicationContext5 = mainActivity4.getApplicationContext();
                                        a1.f("getApplicationContext(...)", applicationContext5);
                                        n0.i(applicationContext5, null);
                                        boolean z5 = BotForegroundService.j;
                                        q6.b(mainActivity4);
                                        MainActivity.z0 = false;
                                        mainActivity4.G();
                                        mainActivity4.Q0((String) p4Var9.a);
                                        if (function2 != null) {
                                            function2.invoke();
                                        }
                                        break;
                                    default:
                                        boolean z6 = MainActivity.z0;
                                        MainActivity mainActivity5 = mainActivity3;
                                        if (!mainActivity5.isFinishing() && !mainActivity5.isDestroyed()) {
                                            Toast.makeText(mainActivity5, (CharSequence) p4Var8.a, 0).show();
                                        }
                                        Function0 function3 = function1;
                                        if (function3 != null) {
                                            function3.invoke();
                                        }
                                        break;
                                }
                            }
                        });
                        return;
                    }
                    return;
                }
        }
    }
}
