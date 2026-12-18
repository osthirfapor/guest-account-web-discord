package o;

import android.app.AlertDialog;
import android.content.Context;
import android.graphics.Color;
import android.view.Window;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import studio.guild.preview.MainActivity;
import studio.guild.preview.R;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r1 implements Runnable {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;

    public /* synthetic */ r1(MainActivity mainActivity, int i) {
        this.a = i;
        this.b = mainActivity;
    }

    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // java.lang.Runnable
    public final void run() {
        int i = 13;
        int i2 = 1;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                this.b.R0(true);
                break;
            case 1:
                boolean z2 = MainActivity.z0;
                MainActivity mainActivity = this.b;
                if (!mainActivity.isFinishing() && !mainActivity.isDestroyed()) {
                    mainActivity.O0(true);
                    break;
                }
                break;
            case 2:
                boolean z3 = MainActivity.z0;
                MainActivity mainActivity2 = this.b;
                if (!mainActivity2.isFinishing() && !mainActivity2.isDestroyed() && !mainActivity2.e0) {
                    AlertDialog alertDialog = mainActivity2.f0;
                    if (alertDialog == null || !alertDialog.isShowing()) {
                        AlertDialog alertDialog2 = mainActivity2.s0;
                        if (alertDialog2 == null || !alertDialog2.isShowing()) {
                            mainActivity2.e0 = true;
                            Context applicationContext = mainActivity2.getApplicationContext();
                            a1.f("getApplicationContext(...)", applicationContext);
                            String strTgChannel = SecureRuntime.tgChannel(applicationContext);
                            LinearLayout linearLayoutW = mainActivity2.w();
                            linearLayoutW.setGravity(1);
                            linearLayoutW.setBackground(mainActivity2.M(Color.rgb(42, 171, 238), 22));
                            mainActivity2.o0(linearLayoutW, 22);
                            ImageView imageView = new ImageView(mainActivity2);
                            imageView.setImageResource(R.drawable.ic_telegram);
                            LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(mainActivity2.B(54), mainActivity2.B(54));
                            layoutParams.bottomMargin = mainActivity2.B(12);
                            linearLayoutW.addView(imageView, layoutParams);
                            a aVar = a.a;
                            String strF = a.f("gate_tg_join", "Join Telegram Channel");
                            int i3 = mainActivity2.d;
                            TextView textViewY = mainActivity2.Y(strF, 19, i3, true);
                            textViewY.setGravity(17);
                            linearLayoutW.addView(textViewY);
                            mainActivity2.F(linearLayoutW, 6);
                            TextView textViewY2 = mainActivity2.Y(SecureRuntime.tgChannelLabel(mainActivity2), 13, Color.rgb(56, 217, 255), true);
                            textViewY2.setGravity(17);
                            linearLayoutW.addView(textViewY2);
                            mainActivity2.F(linearLayoutW, 16);
                            LinearLayout linearLayoutB = m0.b(mainActivity2, 0, 17);
                            linearLayoutB.setBackground(mainActivity2.p(Color.rgb(42, 171, 238), 14));
                            linearLayoutB.setPadding(mainActivity2.B(16), mainActivity2.B(12), mainActivity2.B(16), mainActivity2.B(12));
                            linearLayoutB.setClickable(true);
                            linearLayoutB.setFocusable(true);
                            linearLayoutB.setOnClickListener(new c2(mainActivity2, strTgChannel, 2));
                            linearLayoutB.setOnTouchListener(new s0(i2));
                            ImageView imageView2 = new ImageView(mainActivity2);
                            imageView2.setImageResource(R.drawable.ic_telegram);
                            LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(mainActivity2.B(20), mainActivity2.B(20));
                            layoutParams2.setMarginEnd(mainActivity2.B(8));
                            linearLayoutB.addView(imageView2, layoutParams2);
                            linearLayoutB.addView(mainActivity2.Y(a.f("gate_tg_join", "Join Telegram Channel"), 14, i3, true));
                            linearLayoutW.addView(linearLayoutB, new LinearLayout.LayoutParams(-1, -2));
                            AlertDialog alertDialogCreate = new AlertDialog.Builder(mainActivity2).setView(linearLayoutW).create();
                            MainActivity.i(linearLayoutW);
                            alertDialogCreate.setCancelable(false);
                            alertDialogCreate.setCanceledOnTouchOutside(false);
                            alertDialogCreate.setOnDismissListener(new e2(mainActivity2, alertDialogCreate, 2));
                            Window window = alertDialogCreate.getWindow();
                            if (window != null) {
                                window.setBackgroundDrawableResource(android.R.color.transparent);
                                window.addFlags(2);
                                window.setDimAmount(0.75f);
                            }
                            MainActivity.f(linearLayoutW);
                            mainActivity2.f0 = alertDialogCreate;
                            if (!mainActivity2.isFinishing() && !mainActivity2.isDestroyed()) {
                                try {
                                    alertDialogCreate.show();
                                    Window window2 = alertDialogCreate.getWindow();
                                    if (window2 != null) {
                                        window2.setLayout((int) (mainActivity2.getResources().getDisplayMetrics().widthPixels * 0.88f), -2);
                                    }
                                    break;
                                } catch (Throwable unused) {
                                }
                            }
                            mainActivity2.g.postDelayed(new j0(mainActivity2, alertDialogCreate, 8), 5000L);
                        }
                    }
                    break;
                }
                break;
            case 3:
                boolean z4 = MainActivity.z0;
                MainActivity mainActivity3 = this.b;
                mainActivity3.getClass();
                if (MainActivity.l1() && !mainActivity3.l) {
                    mainActivity3.B0();
                    break;
                }
                break;
            case 4:
                boolean z5 = MainActivity.z0;
                MainActivity mainActivity4 = this.b;
                if (!mainActivity4.isFinishing() && !mainActivity4.isDestroyed()) {
                    MainActivity.y(mainActivity4);
                    break;
                }
                break;
            case 5:
                boolean z6 = MainActivity.z0;
                this.b.R0(false);
                break;
            case 6:
                boolean z7 = MainActivity.z0;
                MainActivity mainActivity5 = this.b;
                if (!mainActivity5.isFinishing() && !mainActivity5.isDestroyed()) {
                    MainActivity.y(mainActivity5);
                    break;
                }
                break;
            case 7:
                boolean z8 = MainActivity.z0;
                MainActivity mainActivity6 = this.b;
                if (!mainActivity6.isFinishing() && !mainActivity6.isDestroyed()) {
                    ImageView imageView3 = mainActivity6.w0;
                    if (imageView3 == null) {
                        imageView3 = null;
                    }
                    if (imageView3 != null) {
                        mainActivity6.n1(imageView3);
                    }
                    break;
                }
                break;
            case 8:
                boolean z9 = MainActivity.z0;
                MainActivity mainActivity7 = this.b;
                mainActivity7.getClass();
                if (MainActivity.l1() && !mainActivity7.l) {
                    mainActivity7.B0();
                    break;
                }
                break;
            case 9:
                boolean z10 = MainActivity.z0;
                this.b.t(false);
                break;
            case 10:
                boolean z11 = MainActivity.z0;
                MainActivity mainActivity8 = this.b;
                if (!mainActivity8.isFinishing() && !mainActivity8.isDestroyed() && MainActivity.l1()) {
                    mainActivity8.O0(true);
                    break;
                }
                break;
            case 11:
                boolean z12 = MainActivity.z0;
                this.b.B0();
                break;
            case 12:
                MainActivity mainActivity9 = this.b;
                boolean z13 = MainActivity.z0;
                if (!mainActivity9.isFinishing() && !mainActivity9.isDestroyed()) {
                    mainActivity9.L().setAlpha(1.0f);
                    if (MainActivity.C0) {
                        mainActivity9.G();
                        mainActivity9.Q0(MainActivity.D0);
                    } else if (MainActivity.A0) {
                        mainActivity9.G();
                        mainActivity9.Z0(MainActivity.B0);
                    } else if (!MainActivity.l1()) {
                        mainActivity9.G();
                    } else if (mainActivity9.e0()) {
                        mainActivity9.n();
                        mainActivity9.B0();
                    } else {
                        mainActivity9.T();
                    }
                    mainActivity9.g.postDelayed(mainActivity9.v0, 1000L);
                    if (!mainActivity9.c0) {
                        mainActivity9.c0 = true;
                        mainActivity9.g.postDelayed(new r1(mainActivity9, i), 500L);
                        break;
                    }
                }
                break;
            case 13:
                boolean z14 = MainActivity.z0;
                this.b.R0(false);
                break;
            default:
                boolean z15 = MainActivity.z0;
                this.b.R0(false);
                break;
        }
    }
}
