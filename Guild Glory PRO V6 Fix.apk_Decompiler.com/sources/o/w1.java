package o;

import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import java.util.Iterator;
import java.util.List;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class w1 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;

    public /* synthetic */ w1(MainActivity mainActivity, int i) {
        this.a = i;
        this.b = mainActivity;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v3, types: [android.view.ViewGroup, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r11v0, types: [android.view.View, android.view.ViewGroup, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r11v1 */
    /* JADX WARN: Type inference failed for: r11v10 */
    /* JADX WARN: Type inference failed for: r11v3 */
    /* JADX WARN: Type inference failed for: r18v0 */
    /* JADX WARN: Type inference failed for: r1v18, types: [android.app.Activity, android.content.Context, java.lang.Object, studio.guild.preview.MainActivity] */
    /* JADX WARN: Type inference failed for: r1v9, types: [android.view.View, android.view.ViewGroup, android.widget.LinearLayout] */
    /* JADX WARN: Type inference failed for: r3v31, types: [android.view.View, android.widget.ScrollView] */
    /* JADX WARN: Type inference failed for: r7v1, types: [android.app.Activity, android.content.Context, studio.guild.preview.MainActivity] */
    /* JADX WARN: Type inference failed for: r8v1, types: [android.view.View, android.view.ViewGroup, android.widget.LinearLayout] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // android.view.View.OnClickListener
    public final void onClick(View view) throws JSONException {
        int i;
        int i2;
        int i3 = 0;
        int i4 = 4;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                this.b.e1();
                return;
            case 1:
                boolean z2 = MainActivity.z0;
                ?? r7 = this.b;
                if (r7.isFinishing() || r7.isDestroyed()) {
                    return;
                }
                ?? W = r7.w();
                W.setBackground(r7.M(-8756071, 22));
                r7.o0(W, 20);
                W.setElevation(r7.B(10));
                MainActivity.i(W);
                ?? linearLayout = new LinearLayout(r7);
                linearLayout.setOrientation(0);
                linearLayout.setGravity(16);
                FrameLayout frameLayout = new FrameLayout(r7);
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setShape(1);
                gradientDrawable.setColor(687848325);
                gradientDrawable.setStroke(r7.B(1), 1728035717);
                frameLayout.setBackground(gradientDrawable);
                int i5 = r7.c;
                frameLayout.addView(new b4(r7, i5), new FrameLayout.LayoutParams(r7.B(18), r7.B(18), 17));
                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(r7.B(34), r7.B(34));
                layoutParams.setMarginEnd(r7.B(10));
                linearLayout.addView(frameLayout, layoutParams);
                a aVar = a.a;
                TextView textViewY = r7.Y(a.f("timer_locked_kicker", "COMING SOON"), 11, i5, true);
                GradientDrawable gradientDrawableP = r7.p(587185029, 99);
                gradientDrawableP.setStroke(r7.B(1), 1442823045);
                textViewY.setBackground(gradientDrawableP);
                textViewY.setPadding(r7.B(10), r7.B(4), r7.B(10), r7.B(4));
                linearLayout.addView(textViewY);
                W.addView(linearLayout);
                r7.F(W, 12);
                r7.a0(W, a.f("timer_locked_title", "Auto Timer Coming Soon"), 20, r7.d, true);
                r7.a0(W, a.f("timer_locked_msg", "Auto Timer will be unlocked in the next update. We will enable it soon."), 14, r7.e, false);
                r7.F(W, 16);
                p4 p4Var = new p4();
                Button button = new Button(r7);
                m0.c("btn_ok", "OK", button, false, 15.0f);
                button.setTypeface(Typeface.DEFAULT_BOLD);
                button.setTextColor(r7.a);
                GradientDrawable gradientDrawable2 = new GradientDrawable(GradientDrawable.Orientation.LEFT_RIGHT, new int[]{i5, Color.rgb(255, 198, 145)});
                gradientDrawable2.setCornerRadius(r7.B(14));
                button.setBackground(gradientDrawable2);
                button.setOnClickListener(new m1(p4Var, 11));
                button.setOnTouchListener(new s0(1));
                W.addView(button, new LinearLayout.LayoutParams(-1, r7.B(46)));
                p4Var.a = r7.Y0(W, true);
                return;
            case 2:
                boolean z3 = MainActivity.z0;
                final ?? r1 = this.b;
                r1.getClass();
                List listK1 = MainActivity.k1();
                if (r1.isFinishing() || r1.isDestroyed() || listK1.isEmpty()) {
                    return;
                }
                ?? W2 = r1.w();
                W2.setBackground(r1.M(-8099670, 22));
                r1.o0(W2, 18);
                W2.setElevation(r1.B(10));
                a aVar2 = a.a;
                r1.a0(W2, a.f("dash_picker_kicker", "DASHBOARD SELECTOR"), 11, r1.c, true);
                r1.a0(W2, a.f("dash_picker_title", "Choose Team to Run"), 20, r1.d, true);
                r1.F(W2, 8);
                ?? scrollView = new ScrollView(r1);
                LinearLayout linearLayoutW = r1.w();
                scrollView.addView(linearLayoutW);
                W2.addView(scrollView, new LinearLayout.LayoutParams(-1, listK1.size() > 4 ? r1.B(260) : -2));
                final p4 p4Var2 = new p4();
                Iterator it = listK1.iterator();
                ?? r11 = W2;
                while (true) {
                    boolean zHasNext = it.hasNext();
                    int i6 = r1.e;
                    int i7 = r1.a;
                    if (!zHasNext) {
                        ?? r0 = r11;
                        r1.F(r0, 8);
                        Button button2 = new Button(r1);
                        a aVar3 = a.a;
                        m0.c("btn_close", "Close", button2, false, 14.0f);
                        button2.setTextColor(i6);
                        GradientDrawable gradientDrawableP2 = r1.p(i7, 12);
                        gradientDrawableP2.setStroke(r1.B(1), -11451810);
                        button2.setBackground(gradientDrawableP2);
                        button2.setOnClickListener(new m1(p4Var2, 8));
                        r0.addView(button2, new LinearLayout.LayoutParams(-1, r1.B(42)));
                        p4Var2.a = r1.Y0(r0, true);
                        return;
                    }
                    JSONObject jSONObject = (JSONObject) it.next();
                    String strOptString = jSONObject.optString("name", "Team " + MainActivity.i1(jSONObject));
                    final int iOptInt = jSONObject.optInt("id");
                    String strOptString2 = jSONObject.optString("region", "IND");
                    String strOptString3 = jSONObject.optString("status", "IDLE");
                    int iOptInt2 = jSONObject.optInt("matches_started", i3);
                    int iOptInt3 = jSONObject.optInt("matches_completed", i3);
                    Iterator it2 = it;
                    if (iOptInt == r1.D) {
                        i2 = 16;
                        i = 1;
                    } else {
                        i = i3;
                        i2 = 16;
                    }
                    LinearLayout linearLayoutB = m0.b(r1, i3, i2);
                    if (i != 0) {
                        i7 = -12898995;
                    }
                    GradientDrawable gradientDrawableP3 = r1.p(i7, 14);
                    int iB = r1.B(1);
                    int i8 = r1.c;
                    if (i == 0) {
                        i8 = -11451810;
                    }
                    gradientDrawableP3.setStroke(iB, i8);
                    linearLayoutB.setBackground(gradientDrawableP3);
                    ?? r18 = r11;
                    LinearLayout linearLayout2 = linearLayoutW;
                    linearLayoutB.setPadding(r1.B(14), r1.B(11), r1.B(14), r1.B(11));
                    linearLayoutB.setOnClickListener(new View.OnClickListener() { // from class: o.r3
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view2) throws JSONException {
                            MainActivity mainActivity = r1;
                            int i9 = iOptInt;
                            p4 p4Var3 = p4Var2;
                            boolean z4 = MainActivity.z0;
                            mainActivity.M0(i9);
                            n0 n0Var = n0.a;
                            n0.l = i9;
                            Object obj = p4Var3.a;
                            if (obj == null) {
                                a1.m("dialog");
                                throw null;
                            }
                            ((AlertDialog) obj).dismiss();
                            mainActivity.v0();
                            JSONObject jSONObjectPut = new JSONObject().put("team_id", i9);
                            a1.f("put(...)", jSONObjectPut);
                            mainActivity.q("select_team", jSONObjectPut, new t1(mainActivity, 5));
                        }
                    });
                    LinearLayout linearLayoutW2 = r1.w();
                    String str = strOptString + "  ·  " + strOptString2;
                    int i9 = r1.d;
                    linearLayoutW2.addView(r1.Y(str, 15, i != 0 ? i8 : i9, true));
                    a aVar4 = a.a;
                    linearLayoutW2.addView(r1.Y(a.g("dash_picker_sub", Integer.valueOf(iOptInt2), Integer.valueOf(iOptInt3)), 12, i6, false));
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams2.setMarginEnd(r1.B(8));
                    linearLayoutB.addView(linearLayoutW2, layoutParams2);
                    a1.d(strOptString3);
                    TextView textViewY2 = r1.Y(strOptString3, 10, i9, true);
                    textViewY2.setBackground(r1.p(MainActivity.c1(strOptString3), 8));
                    textViewY2.setPadding(r1.B(8), r1.B(4), r1.B(8), r1.B(4));
                    linearLayoutB.addView(textViewY2);
                    LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                    layoutParams3.bottomMargin = r1.B(8);
                    linearLayoutW = linearLayout2;
                    linearLayoutW.addView(linearLayoutB, layoutParams3);
                    it = it2;
                    r11 = r18;
                    i3 = 0;
                }
                break;
            case 3:
                MainActivity mainActivity = this.b;
                mainActivity.k = "Home";
                mainActivity.B0();
                mainActivity.q1(new l1(mainActivity, 1));
                return;
            case 4:
                boolean z4 = MainActivity.z0;
                this.b.B0();
                return;
            case 5:
                MainActivity mainActivity2 = this.b;
                mainActivity2.f5o.clear();
                mainActivity2.q("clear_logs", new JSONObject(), new t1(mainActivity2, 8));
                return;
            case 6:
                boolean z5 = MainActivity.z0;
                this.b.e1();
                return;
            case 7:
                boolean z6 = MainActivity.z0;
                MainActivity mainActivity3 = this.b;
                mainActivity3.getClass();
                mainActivity3.q1(new l1(mainActivity3, 1));
                return;
            case 8:
                boolean z7 = MainActivity.z0;
                MainActivity mainActivity4 = this.b;
                mainActivity4.m0(SecureRuntime.tgChannel(mainActivity4));
                return;
            case 9:
                boolean z8 = MainActivity.z0;
                MainActivity mainActivity5 = this.b;
                mainActivity5.getClass();
                mainActivity5.q1(new l1(mainActivity5, 1));
                return;
            case 10:
                boolean z9 = MainActivity.z0;
                MainActivity mainActivity6 = this.b;
                mainActivity6.getClass();
                if (!MainActivity.l1()) {
                    mainActivity6.G();
                    return;
                }
                mainActivity6.l = true;
                mainActivity6.p.clear();
                mainActivity6.q.clear();
                mainActivity6.r.clear();
                mainActivity6.s.clear();
                mainActivity6.t.clear();
                mainActivity6.w = null;
                mainActivity6.x = null;
                mainActivity6.y = null;
                mainActivity6.z = null;
                mainActivity6.A = null;
                mainActivity6.B = null;
                mainActivity6.C = null;
                mainActivity6.N = null;
                mainActivity6.O = null;
                mainActivity6.P = null;
                mainActivity6.Q = null;
                mainActivity6.E = null;
                mainActivity6.F = null;
                mainActivity6.G = null;
                mainActivity6.H = null;
                mainActivity6.I = null;
                mainActivity6.J = null;
                mainActivity6.K = null;
                mainActivity6.L = null;
                mainActivity6.M = null;
                mainActivity6.v = true;
                mainActivity6.y0();
                LinearLayout linearLayout3 = new LinearLayout(mainActivity6);
                linearLayout3.setOrientation(0);
                linearLayout3.setGravity(16);
                linearLayout3.setPadding(mainActivity6.B(16), mainActivity6.B(10), mainActivity6.B(16), mainActivity6.B(10));
                int i10 = mainActivity6.b;
                linearLayout3.setBackgroundColor(i10);
                a aVar5 = a.a;
                String strF = a.f("btn_back", "<  Back");
                int i11 = mainActivity6.c;
                TextView textViewY3 = mainActivity6.Y(strF, 16, i11, true);
                textViewY3.setPadding(mainActivity6.B(4), mainActivity6.B(6), mainActivity6.B(12), mainActivity6.B(6));
                textViewY3.setOnClickListener(new w1(mainActivity6, i4));
                linearLayout3.addView(textViewY3);
                String strF2 = a.f("logs_title", "Live Match Logs");
                int i12 = mainActivity6.d;
                linearLayout3.addView(mainActivity6.Y(strF2, 18, i12, true), new LinearLayout.LayoutParams(0, -2, 1.0f));
                TextView textView = new TextView(mainActivity6);
                textView.setText(a.f("btn_clear", "Clear"));
                textView.setTextSize(13.0f);
                textView.setTextColor(mainActivity6.e);
                Typeface typeface = Typeface.DEFAULT_BOLD;
                textView.setTypeface(typeface);
                int i13 = mainActivity6.a;
                GradientDrawable gradientDrawableP4 = mainActivity6.p(i13, 8);
                gradientDrawableP4.setStroke(mainActivity6.B(1), -11451810);
                textView.setBackground(gradientDrawableP4);
                textView.setPadding(mainActivity6.B(12), mainActivity6.B(6), mainActivity6.B(12), mainActivity6.B(6));
                textView.setOnClickListener(new w1(mainActivity6, 5));
                linearLayout3.addView(textView);
                mainActivity6.L().addView(linearLayout3, new LinearLayout.LayoutParams(-1, -2));
                ScrollView scrollView2 = new ScrollView(mainActivity6);
                scrollView2.setBackgroundColor(Color.rgb(16, 13, 24));
                TextView textViewY4 = mainActivity6.Y("", 13, i12, false);
                textViewY4.setSingleLine(false);
                textViewY4.setTypeface(Typeface.MONOSPACE);
                textViewY4.setTextDirection(3);
                textViewY4.setTextAlignment(5);
                textViewY4.setPadding(mainActivity6.B(14), mainActivity6.B(14), mainActivity6.B(14), mainActivity6.B(14));
                scrollView2.addView(textViewY4, new LinearLayout.LayoutParams(-1, -2));
                mainActivity6.u = textViewY4;
                mainActivity6.L().addView(scrollView2, new LinearLayout.LayoutParams(-1, 0, 1.0f));
                LinearLayout linearLayoutB2 = m0.b(mainActivity6, 0, 16);
                linearLayoutB2.setPadding(mainActivity6.B(12), mainActivity6.B(10), mainActivity6.B(12), mainActivity6.B(12));
                linearLayoutB2.setBackgroundColor(i10);
                Button button3 = new Button(mainActivity6);
                m0.c("logs_top", "Top", button3, false, 13.0f);
                button3.setTextColor(i12);
                GradientDrawable gradientDrawableP5 = mainActivity6.p(i13, 10);
                gradientDrawableP5.setStroke(mainActivity6.B(1), -11451810);
                button3.setBackground(gradientDrawableP5);
                button3.setOnClickListener(new k2(mainActivity6, scrollView2, 1));
                p4 p4Var3 = new p4();
                Button button4 = new Button(mainActivity6);
                m0.c("logs_follow_on", "Follow: ON", button4, false, 13.0f);
                button4.setTextColor(i11);
                button4.setTypeface(typeface);
                GradientDrawable gradientDrawableP6 = mainActivity6.p(i13, 10);
                gradientDrawableP6.setStroke(mainActivity6.B(1), i11);
                button4.setBackground(gradientDrawableP6);
                button4.setOnClickListener(new f1(mainActivity6, button4, scrollView2, 2));
                p4Var3.a = button4;
                Button button5 = new Button(mainActivity6);
                m0.c("logs_bottom", "Bottom", button5, false, 13.0f);
                button5.setTextColor(i13);
                button5.setTypeface(typeface);
                button5.setBackground(mainActivity6.p(i11, 10));
                button5.setOnClickListener(new f1(mainActivity6, p4Var3, scrollView2, 3));
                LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(0, mainActivity6.B(42), 1.0f);
                layoutParams4.setMarginEnd(mainActivity6.B(6));
                linearLayoutB2.addView(button3, layoutParams4);
                Object obj = p4Var3.a;
                if (obj == null) {
                    a1.m("followBtn");
                    throw null;
                }
                LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(0, mainActivity6.B(42), 1.4f);
                layoutParams5.setMarginEnd(mainActivity6.B(6));
                linearLayoutB2.addView((Button) obj, layoutParams5);
                linearLayoutB2.addView(button5, new LinearLayout.LayoutParams(0, mainActivity6.B(42), 1.0f));
                mainActivity6.L().addView(linearLayoutB2, new LinearLayout.LayoutParams(-1, -2));
                mainActivity6.w0();
                return;
            case 11:
                MainActivity mainActivity7 = this.b;
                mainActivity7.f5o.clear();
                mainActivity7.q("clear_logs", new JSONObject(), new t1(mainActivity7, 4));
                return;
            case 12:
                boolean z10 = MainActivity.z0;
                this.b.U0();
                return;
            case 13:
                boolean z11 = MainActivity.z0;
                MainActivity mainActivity8 = this.b;
                mainActivity8.m0(SecureRuntime.tgContact2(mainActivity8));
                return;
            case 14:
                boolean z12 = MainActivity.z0;
                MainActivity mainActivity9 = this.b;
                mainActivity9.m0(SecureRuntime.tgChannel(mainActivity9));
                return;
            default:
                boolean z13 = MainActivity.z0;
                this.b.e1();
                return;
        }
    }

    public /* synthetic */ w1(MainActivity mainActivity, int i, int i2) {
        this.a = i2;
        this.b = mainActivity;
    }
}
