package o;

import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import kotlin.jvm.functions.Function1;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j0 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ Object c;

    public /* synthetic */ j0(Object obj, Object obj2, int i) {
        this.a = i;
        this.b = obj;
        this.c = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() throws JSONException {
        JSONObject jSONObjectOptJSONObject;
        JSONObject jSONObjectPut;
        JSONObject jSONObjectOptJSONObject2;
        String strF;
        final int i = 3;
        final int i2 = 2;
        final int i3 = 4;
        final int i4 = 0;
        final int i5 = 1;
        switch (this.a) {
            case 0:
                Context context = (Context) this.b;
                r0 r0Var = (r0) this.c;
                try {
                    SecureRuntime secureRuntime = SecureRuntime.INSTANCE;
                    a1.d(context);
                    JSONObject jSONObjectCall$default = SecureRuntime.call$default(secureRuntime, context, "get_state", null, 4, null);
                    if (jSONObjectCall$default.optBoolean("ok", false) && (jSONObjectOptJSONObject = jSONObjectCall$default.optJSONObject("data")) != null) {
                        n0.m = jSONObjectOptJSONObject;
                        n0 n0Var = n0.a;
                        n0.f();
                    }
                    r0Var.invoke(n0.m);
                    break;
                } catch (Throwable unused) {
                }
                n0.h.set(false);
                return;
            case 1:
                Context context2 = (Context) this.b;
                Function1 function1 = (Function1) this.c;
                try {
                    jSONObjectPut = SecureRuntime.INSTANCE.resetSession();
                    break;
                } catch (Throwable th) {
                    JSONObject jSONObjectPut2 = new JSONObject().put("ok", false);
                    String message = th.getMessage();
                    if (message == null) {
                        message = "Stop failed";
                    }
                    jSONObjectPut = jSONObjectPut2.put("error", message);
                }
                try {
                    SecureRuntime secureRuntime2 = SecureRuntime.INSTANCE;
                    if (secureRuntime2.getActiveEngineVersion().length() > 0) {
                        a1.d(context2);
                        JSONObject jSONObjectCall$default2 = SecureRuntime.call$default(secureRuntime2, context2, "get_state", null, 4, null);
                        if (jSONObjectCall$default2.optBoolean("ok", false) && (jSONObjectOptJSONObject2 = jSONObjectCall$default2.optJSONObject("data")) != null) {
                            n0.m = jSONObjectOptJSONObject2;
                        }
                    }
                    break;
                } catch (Throwable unused2) {
                }
                boolean z = BotForegroundService.j;
                a1.d(context2);
                q6.b(context2);
                n0.j = n0.m.optBoolean("engine_ready", false) ? 6 : 1;
                if (function1 != null) {
                    a1.d(jSONObjectPut);
                    function1.invoke(jSONObjectPut);
                    return;
                }
                return;
            case 2:
                FloatingOverlayService floatingOverlayService = (FloatingOverlayService) this.b;
                String str = (String) this.c;
                boolean z2 = FloatingOverlayService.x;
                Toast.makeText(floatingOverlayService.getApplicationContext(), str, 1).show();
                Context applicationContext = floatingOverlayService.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext);
                Intent intent = new Intent(applicationContext, (Class<?>) BotForegroundService.class);
                intent.setAction("studio.guild.preview.ACTION_STOP");
                try {
                    try {
                        if (BotForegroundService.j) {
                            applicationContext.startService(intent);
                        } else {
                            applicationContext.stopService(new Intent(applicationContext, (Class<?>) BotForegroundService.class));
                        }
                        return;
                    } catch (Throwable unused3) {
                        applicationContext.stopService(new Intent(applicationContext, (Class<?>) BotForegroundService.class));
                        return;
                    }
                } catch (Throwable unused4) {
                    return;
                }
            case 3:
                boolean z3 = FloatingOverlayService.x;
                Toast.makeText(((FloatingOverlayService) this.b).getApplicationContext(), "Verification check failed: " + ((x4) this.c).a, 0).show();
                return;
            case 4:
                MainActivity mainActivity = (MainActivity) this.b;
                final f3 f3Var = (f3) this.c;
                boolean z4 = MainActivity.z0;
                SecureRuntime secureRuntime3 = SecureRuntime.INSTANCE;
                Context applicationContext2 = mainActivity.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext2);
                f5 f5VarCheckAppStatusDirect = secureRuntime3.checkAppStatusDirect(applicationContext2);
                if (f5VarCheckAppStatusDirect instanceof e5) {
                    MainActivity.C0 = true;
                    MainActivity.D0 = "Integrity violation: " + ((e5) f5VarCheckAppStatusDirect).b;
                    MainActivity.z0 = false;
                    mainActivity.g.post(new Runnable() { // from class: o.u2
                        @Override // java.lang.Runnable
                        public final void run() {
                            switch (i4) {
                                case 0:
                                    boolean z5 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 1:
                                    boolean z6 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 2:
                                    boolean z7 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 3:
                                    f3Var.invoke(Boolean.TRUE, MainActivity.B0);
                                    break;
                                case 4:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                                default:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                            }
                        }
                    });
                    return;
                }
                if (f5VarCheckAppStatusDirect instanceof b5) {
                    MainActivity.A0 = true;
                    String strTgChannelUrl = ((b5) f5VarCheckAppStatusDirect).b;
                    if (e6.z(strTgChannelUrl)) {
                        Context applicationContext3 = mainActivity.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext3);
                        strTgChannelUrl = SecureRuntime.tgChannelUrl(applicationContext3);
                    }
                    MainActivity.B0 = strTgChannelUrl;
                    MainActivity.z0 = false;
                } else if (f5VarCheckAppStatusDirect instanceof d5) {
                    MainActivity.A0 = false;
                } else {
                    if (!(f5VarCheckAppStatusDirect instanceof c5)) {
                        throw new i4();
                    }
                    Context applicationContext4 = mainActivity.getApplicationContext();
                    a1.f("getApplicationContext(...)", applicationContext4);
                    if (!SecureRuntime.checkIntegrity(applicationContext4)) {
                        MainActivity.C0 = true;
                        MainActivity.D0 = "Integrity check failed";
                        MainActivity.z0 = false;
                    }
                }
                Context applicationContext5 = mainActivity.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext5);
                b6 b6VarAttestAndSync$default = SecureRuntime.attestAndSync$default(secureRuntime3, applicationContext5, false, true, 2, null);
                if (b6VarAttestAndSync$default instanceof x5) {
                    MainActivity.C0 = true;
                    MainActivity.D0 = ((x5) b6VarAttestAndSync$default).a;
                    MainActivity.z0 = false;
                    mainActivity.g.post(new Runnable() { // from class: o.u2
                        @Override // java.lang.Runnable
                        public final void run() {
                            switch (i5) {
                                case 0:
                                    boolean z5 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 1:
                                    boolean z6 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 2:
                                    boolean z7 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 3:
                                    f3Var.invoke(Boolean.TRUE, MainActivity.B0);
                                    break;
                                case 4:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                                default:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                            }
                        }
                    });
                    return;
                }
                if (b6VarAttestAndSync$default instanceof z5) {
                    MainActivity.C0 = true;
                    MainActivity.D0 = "Integrity violation: " + ((z5) b6VarAttestAndSync$default).b;
                    MainActivity.z0 = false;
                    mainActivity.g.post(new Runnable() { // from class: o.u2
                        @Override // java.lang.Runnable
                        public final void run() {
                            switch (i2) {
                                case 0:
                                    boolean z5 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 1:
                                    boolean z6 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 2:
                                    boolean z7 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 3:
                                    f3Var.invoke(Boolean.TRUE, MainActivity.B0);
                                    break;
                                case 4:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                                default:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                            }
                        }
                    });
                    return;
                }
                if (b6VarAttestAndSync$default instanceof a6) {
                    MainActivity.A0 = true;
                    String strTgChannelUrl2 = ((a6) b6VarAttestAndSync$default).b;
                    if (e6.z(strTgChannelUrl2)) {
                        Context applicationContext6 = mainActivity.getApplicationContext();
                        a1.f("getApplicationContext(...)", applicationContext6);
                        strTgChannelUrl2 = SecureRuntime.tgChannelUrl(applicationContext6);
                    }
                    MainActivity.B0 = strTgChannelUrl2;
                    MainActivity.z0 = false;
                    mainActivity.g.post(new Runnable() { // from class: o.u2
                        @Override // java.lang.Runnable
                        public final void run() {
                            switch (i) {
                                case 0:
                                    boolean z5 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 1:
                                    boolean z6 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 2:
                                    boolean z7 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 3:
                                    f3Var.invoke(Boolean.TRUE, MainActivity.B0);
                                    break;
                                case 4:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                                default:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                            }
                        }
                    });
                    return;
                }
                if (b6VarAttestAndSync$default instanceof studio.guild.preview.a) {
                    MainActivity.C0 = false;
                    MainActivity.D0 = "";
                    MainActivity.z0 = false;
                    mainActivity.g.post(new Runnable() { // from class: o.u2
                        @Override // java.lang.Runnable
                        public final void run() {
                            switch (i3) {
                                case 0:
                                    boolean z5 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 1:
                                    boolean z6 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 2:
                                    boolean z7 = MainActivity.z0;
                                    f3Var.invoke(Boolean.FALSE, "");
                                    break;
                                case 3:
                                    f3Var.invoke(Boolean.TRUE, MainActivity.B0);
                                    break;
                                case 4:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                                default:
                                    f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                    break;
                            }
                        }
                    });
                    return;
                }
                if (!(b6VarAttestAndSync$default instanceof y5)) {
                    throw new i4();
                }
                MainActivity.z0 = false;
                final int i6 = 5;
                mainActivity.g.post(new Runnable() { // from class: o.u2
                    @Override // java.lang.Runnable
                    public final void run() {
                        switch (i6) {
                            case 0:
                                boolean z5 = MainActivity.z0;
                                f3Var.invoke(Boolean.FALSE, "");
                                break;
                            case 1:
                                boolean z6 = MainActivity.z0;
                                f3Var.invoke(Boolean.FALSE, "");
                                break;
                            case 2:
                                boolean z7 = MainActivity.z0;
                                f3Var.invoke(Boolean.FALSE, "");
                                break;
                            case 3:
                                f3Var.invoke(Boolean.TRUE, MainActivity.B0);
                                break;
                            case 4:
                                f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                break;
                            default:
                                f3Var.invoke(Boolean.valueOf(MainActivity.A0), MainActivity.B0);
                                break;
                        }
                    }
                });
                return;
            case 5:
                boolean z5 = MainActivity.z0;
                String str2 = (String) this.c;
                a1.d(str2);
                MainActivity mainActivity2 = (MainActivity) this.b;
                if (mainActivity2.isFinishing() || mainActivity2.isDestroyed()) {
                    return;
                }
                AlertDialog alertDialog = mainActivity2.n0;
                if (alertDialog == null || !alertDialog.isShowing()) {
                    if (e6.z(str2)) {
                        JSONObject jSONObjectC = MainActivity.c();
                        String strOptString = jSONObjectC != null ? jSONObjectC.optString("guild_id") : null;
                        String str3 = strOptString != null ? strOptString : "";
                        str2 = e6.z(str3) ? "-" : str3;
                    }
                    int iRgb = Color.rgb(52, 227, 154);
                    LinearLayout linearLayoutW = mainActivity2.w();
                    linearLayoutW.setBackground(mainActivity2.M(iRgb, 22));
                    mainActivity2.o0(linearLayoutW, 20);
                    linearLayoutW.setElevation(mainActivity2.B(10));
                    MainActivity.i(linearLayoutW);
                    a aVar = a.a;
                    TextView textViewY = mainActivity2.Y(a.f("guild_req_kicker", "GUILD JOIN REQUEST SENT"), 11, iRgb, true);
                    GradientDrawable gradientDrawableP = mainActivity2.p(Color.argb(38, 52, 227, 154), 99);
                    gradientDrawableP.setStroke(mainActivity2.B(1), Color.argb(120, 52, 227, 154));
                    textViewY.setBackground(gradientDrawableP);
                    textViewY.setPadding(mainActivity2.B(10), mainActivity2.B(4), mainActivity2.B(10), mainActivity2.B(4));
                    linearLayoutW.addView(textViewY, new LinearLayout.LayoutParams(-2, -2));
                    mainActivity2.F(linearLayoutW, 12);
                    mainActivity2.a0(linearLayoutW, a.f("guild_req_title", "Join Request Sent!"), 20, mainActivity2.d, true);
                    mainActivity2.a0(linearLayoutW, a.g("guild_req_msg", str2), 14, mainActivity2.e, false);
                    mainActivity2.F(linearLayoutW, 16);
                    p4 p4Var = new p4();
                    Button button = new Button(mainActivity2);
                    m0.c("btn_ok", "OK", button, false, 15.0f);
                    button.setTypeface(Typeface.DEFAULT_BOLD);
                    button.setTextColor(mainActivity2.a);
                    GradientDrawable gradientDrawable = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{iRgb, Color.rgb(112, 240, 185)});
                    gradientDrawable.setCornerRadius(mainActivity2.B(14));
                    button.setBackground(gradientDrawable);
                    button.setOnClickListener(new m1(p4Var, 4));
                    button.setOnTouchListener(new s0(1));
                    linearLayoutW.addView(button, new LinearLayout.LayoutParams(-1, mainActivity2.B(46)));
                    AlertDialog alertDialogY0 = mainActivity2.Y0(linearLayoutW, true);
                    p4Var.a = alertDialogY0;
                    alertDialogY0.setOnDismissListener(new j1(mainActivity2, p4Var, i5));
                    Object obj = p4Var.a;
                    if (obj != null) {
                        mainActivity2.n0 = (AlertDialog) obj;
                        return;
                    } else {
                        a1.m("dlg");
                        throw null;
                    }
                }
                return;
            case 6:
                boolean z6 = MainActivity.z0;
                LinearLayout linearLayout = (LinearLayout) this.b;
                linearLayout.animate().translationX(-((MainActivity) this.c).B(6)).setDuration(55L).withEndAction(new u0(i2, linearLayout)).start();
                return;
            case 7:
                boolean z7 = MainActivity.z0;
                ((Function1) this.b).invoke((JSONObject) this.c);
                return;
            case 8:
                boolean z8 = MainActivity.z0;
                MainActivity mainActivity3 = (MainActivity) this.b;
                if (mainActivity3.isFinishing() || mainActivity3.isDestroyed()) {
                    return;
                }
                AlertDialog alertDialog2 = (AlertDialog) this.c;
                if (alertDialog2.isShowing()) {
                    try {
                        alertDialog2.dismiss();
                        return;
                    } catch (Throwable unused5) {
                        return;
                    }
                }
                return;
            case 9:
                boolean z9 = MainActivity.z0;
                MainActivity mainActivity4 = (MainActivity) this.b;
                if (mainActivity4.isFinishing() || mainActivity4.isDestroyed() || !((m4) this.c).a) {
                    return;
                }
                if (MainActivity.l1()) {
                    mainActivity4.B0();
                    return;
                } else {
                    mainActivity4.G();
                    return;
                }
            default:
                TextView textView = (TextView) this.b;
                MainActivity mainActivity5 = (MainActivity) this.c;
                boolean z10 = MainActivity.z0;
                if (mainActivity5.e0()) {
                    n0 n0Var2 = n0.a;
                    if (n0.j == 10) {
                        a aVar2 = a.a;
                        strF = a.f("splash_err", "Runtime error");
                    } else if (n0.j == 2 || n0.j == 3 || n0.j == 4) {
                        a aVar3 = a.a;
                        strF = a.f("splash_prep", "Preparing engine in RAM...");
                    } else {
                        a aVar4 = a.a;
                        strF = a.f("splash_ready", "Ready");
                    }
                } else {
                    a aVar5 = a.a;
                    strF = a.f("splash_mod_req", "Module installation required");
                }
                textView.setText(strF);
                return;
        }
    }
}
