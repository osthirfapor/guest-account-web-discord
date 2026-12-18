package o;

import android.app.AlertDialog;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.Intent;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.TextUtils;
import android.view.View;
import android.view.ViewGroup;
import android.widget.Button;
import android.widget.EditText;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ProgressBar;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;
import com.chaquo.python.internal.Common;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.MainActivity;
import studio.guild.preview.R;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l1 implements Function0 {
    public final /* synthetic */ int a;
    public final /* synthetic */ ContextWrapper b;

    public /* synthetic */ l1(ContextWrapper contextWrapper, int i) {
        this.a = i;
        this.b = contextWrapper;
    }

    @Override // kotlin.jvm.functions.Function0
    public final Object invoke() throws JSONException {
        int i;
        int i2;
        int i3;
        int i4;
        int iOptInt;
        String strG;
        Button button;
        String str = "Guild";
        String str2 = "name";
        String str3 = "IND";
        String str4 = "region";
        String str5 = "guild_id";
        int i5 = 3;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                n0 n0Var = n0.a;
                MainActivity mainActivity = (MainActivity) this.b;
                Context applicationContext = mainActivity.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext);
                n0.g(applicationContext, new t1(mainActivity, 10));
                mainActivity.B0();
                return q6.c;
            case 1:
                final MainActivity mainActivity2 = (MainActivity) this.b;
                boolean z2 = MainActivity.z0;
                if (!mainActivity2.isFinishing() && !mainActivity2.isDestroyed()) {
                    if (MainActivity.l1()) {
                        JSONArray jSONArrayP = MainActivity.P();
                        n0 n0Var2 = n0.a;
                        String strOptString = n0.m.optString("active_guild_id", "");
                        JSONArray jSONArrayD = MainActivity.d();
                        LinearLayout linearLayoutW = mainActivity2.w();
                        linearLayoutW.setBackground(mainActivity2.M(-8099670, 22));
                        mainActivity2.o0(linearLayoutW, 18);
                        linearLayoutW.setElevation(mainActivity2.B(10));
                        a aVar = a.a;
                        mainActivity2.a0(linearLayoutW, a.f("guild_kicker", "YOUR GUILDS"), 12, mainActivity2.c, true);
                        mainActivity2.a0(linearLayoutW, a.f("guild_title", "Select, edit, or add a guild"), 20, mainActivity2.d, true);
                        mainActivity2.F(linearLayoutW, 8);
                        ScrollView scrollView = new ScrollView(mainActivity2);
                        LinearLayout linearLayoutW2 = mainActivity2.w();
                        scrollView.addView(linearLayoutW2);
                        linearLayoutW.addView(scrollView, new LinearLayout.LayoutParams(-1, mainActivity2.B(250)));
                        final p4 p4Var = new p4();
                        if (jSONArrayP.length() == 0) {
                            linearLayoutW2.addView(mainActivity2.Y(a.f("guild_none", "No guilds created yet."), 14, mainActivity2.e, false));
                        }
                        int length = jSONArrayP.length();
                        int i6 = 0;
                        while (true) {
                            if (i6 >= length) {
                                mainActivity2.F(linearLayoutW, 8);
                                Button button2 = new Button(mainActivity2);
                                a aVar2 = a.a;
                                m0.c("guild_create_new", "+  Create New Guild", button2, false, 15.0f);
                                button2.setTextColor(mainActivity2.a);
                                button2.setTypeface(Typeface.DEFAULT_BOLD);
                                button2.setBackground(mainActivity2.N(12));
                                button2.setOnClickListener(new g1(p4Var, mainActivity2, 6));
                                linearLayoutW.addView(button2, new LinearLayout.LayoutParams(-1, mainActivity2.B(46)));
                                mainActivity2.F(linearLayoutW, 8);
                                Button button3 = new Button(mainActivity2);
                                m0.c("btn_close", "Close", button3, false, 14.0f);
                                button3.setTextColor(mainActivity2.e);
                                GradientDrawable gradientDrawableP = mainActivity2.p(mainActivity2.a, 12);
                                gradientDrawableP.setStroke(mainActivity2.B(1), -11451810);
                                button3.setBackground(gradientDrawableP);
                                button3.setOnClickListener(new m1(p4Var, 3));
                                linearLayoutW.addView(button3, new LinearLayout.LayoutParams(-1, mainActivity2.B(42)));
                                p4Var.a = mainActivity2.Y0(linearLayoutW, true);
                                break;
                            }
                            JSONObject jSONObjectOptJSONObject = jSONArrayP.optJSONObject(i6);
                            if (jSONObjectOptJSONObject == null) {
                                jSONArrayD = jSONArrayD;
                                str4 = str4;
                                i3 = 1;
                            } else {
                                final String strOptString2 = jSONObjectOptJSONObject.optString(str2, str);
                                final String strOptString3 = jSONObjectOptJSONObject.optString(str5);
                                String strOptString4 = jSONObjectOptJSONObject.optString(str4, str3);
                                boolean zB = a1.b(strOptString3, strOptString);
                                Iterable iterableP = a1.p(0, jSONArrayD.length());
                                if ((iterableP instanceof Collection) && ((Collection) iterableP).isEmpty()) {
                                    i2 = 0;
                                    i = 0;
                                } else {
                                    Iterator it = iterableP.iterator();
                                    i = 0;
                                    while (((y0) it).c) {
                                        JSONObject jSONObjectOptJSONObject2 = jSONArrayD.optJSONObject(((y0) it).a());
                                        if (a1.b(jSONObjectOptJSONObject2 != null ? jSONObjectOptJSONObject2.optString(str5) : null, strOptString3) && (i = i + 1) < 0) {
                                            throw new ArithmeticException("Count overflow has happened.");
                                        }
                                    }
                                    i2 = 0;
                                }
                                LinearLayout linearLayoutB = m0.b(mainActivity2, i2, 16);
                                GradientDrawable gradientDrawableP2 = mainActivity2.p(zB ? -12898995 : mainActivity2.a, 14);
                                gradientDrawableP2.setStroke(mainActivity2.B(1), zB ? mainActivity2.c : -11451810);
                                linearLayoutB.setBackground(gradientDrawableP2);
                                linearLayoutB.setPadding(mainActivity2.B(12), mainActivity2.B(10), mainActivity2.B(10), mainActivity2.B(10));
                                linearLayoutB.setOnClickListener(new f1(mainActivity2, strOptString3, p4Var, 1));
                                LinearLayout linearLayoutW3 = mainActivity2.w();
                                a1.d(strOptString2);
                                linearLayoutW3.addView(mainActivity2.Y(strOptString2, 15, mainActivity2.d, true));
                                a aVar3 = a.a;
                                linearLayoutW3.addView(mainActivity2.Y(a.g("guild_teams_count", strOptString3, Integer.valueOf(i), strOptString4), 11, mainActivity2.e, false));
                                LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                                layoutParams.setMarginEnd(mainActivity2.B(8));
                                linearLayoutB.addView(linearLayoutW3, layoutParams);
                                FrameLayout frameLayoutS = mainActivity2.S(R.drawable.ic_edit, mainActivity2.c, mainActivity2.b, -10135693, 32, new f2(mainActivity2, p4Var, jSONObjectOptJSONObject));
                                ViewGroup.LayoutParams layoutParams2 = frameLayoutS.getLayoutParams();
                                a1.e("null cannot be cast to non-null type android.widget.LinearLayout.LayoutParams", layoutParams2);
                                ((LinearLayout.LayoutParams) layoutParams2).setMarginEnd(mainActivity2.B(6));
                                linearLayoutB.addView(frameLayoutS);
                                boolean z3 = jSONObjectOptJSONObject.optBoolean("invalid", false) && i > 0;
                                final boolean z4 = z3;
                                final int i7 = i;
                                FrameLayout frameLayoutS2 = mainActivity2.S(R.drawable.ic_delete, Color.rgb(255, 115, 138), mainActivity2.b, Color.rgb(145, 70, 88), 32, new Function0() { // from class: o.g2
                                    @Override // kotlin.jvm.functions.Function0
                                    public final Object invoke() {
                                        boolean z5 = MainActivity.z0;
                                        boolean z6 = z4;
                                        final MainActivity mainActivity3 = mainActivity2;
                                        if (z6) {
                                            Toast.makeText(mainActivity3, "Invalid guild with team(s) cannot be deleted — tap Edit -> Change Guild ID", 1).show();
                                        } else {
                                            a aVar4 = a.a;
                                            String strF = a.f("guild_del_tag", "DELETE GUILD");
                                            final String str6 = strOptString2;
                                            String strG2 = a.g("guild_del_title", str6);
                                            Integer numValueOf = Integer.valueOf(i7);
                                            final String str7 = strOptString3;
                                            String strG3 = a.g("guild_del_desc", str7, numValueOf);
                                            final p4 p4Var2 = p4Var;
                                            MainActivity.P0(mainActivity3, strF, strG2, strG3, new Function0() { // from class: o.h3
                                                @Override // kotlin.jvm.functions.Function0
                                                public final Object invoke() throws JSONException {
                                                    boolean z7 = MainActivity.z0;
                                                    JSONObject jSONObject = new JSONObject();
                                                    String str8 = str7;
                                                    JSONObject jSONObjectPut = jSONObject.put("guild_id", str8);
                                                    a1.f("put(...)", jSONObjectPut);
                                                    p4 p4Var3 = p4Var2;
                                                    String str9 = str6;
                                                    MainActivity mainActivity4 = mainActivity3;
                                                    mainActivity4.q("delete_guild", jSONObjectPut, new f0(mainActivity4, str8, p4Var3, (Object) str9, 4));
                                                    return q6.c;
                                                }
                                            });
                                        }
                                        return q6.c;
                                    }
                                });
                                if (z3) {
                                    frameLayoutS2.setAlpha(0.3f);
                                }
                                linearLayoutB.addView(frameLayoutS2);
                                LinearLayout.LayoutParams layoutParams3 = new LinearLayout.LayoutParams(-1, -2);
                                layoutParams3.bottomMargin = mainActivity2.B(8);
                                linearLayoutW2.addView(linearLayoutB, layoutParams3);
                                i3 = 1;
                            }
                            i6 += i3;
                            jSONArrayP = jSONArrayP;
                            str = str;
                            length = length;
                            strOptString = strOptString;
                            str2 = str2;
                            str4 = str4;
                            jSONArrayD = jSONArrayD;
                            str5 = str5;
                            str3 = str3;
                        }
                    } else {
                        mainActivity2.G();
                    }
                }
                return q6.c;
            case 2:
                boolean z5 = MainActivity.z0;
                MainActivity mainActivity3 = (MainActivity) this.b;
                mainActivity3.getClass();
                mainActivity3.q1(new l1(mainActivity3, 18));
                return q6.c;
            case 3:
                MainActivity mainActivity4 = (MainActivity) this.b;
                mainActivity4.k = "Team";
                mainActivity4.B0();
                return q6.c;
            case 4:
                boolean z6 = MainActivity.z0;
                MainActivity mainActivity5 = (MainActivity) this.b;
                mainActivity5.m0(SecureRuntime.tgContact2(mainActivity5));
                return q6.c;
            case 5:
                boolean z7 = MainActivity.z0;
                ((MainActivity) this.b).finishAffinity();
                return q6.c;
            case 6:
                boolean z8 = MainActivity.z0;
                MainActivity mainActivity6 = (MainActivity) this.b;
                mainActivity6.getClass();
                mainActivity6.q1(new l1(mainActivity6, 18));
                return q6.c;
            case 7:
                boolean z9 = MainActivity.z0;
                ((MainActivity) this.b).T();
                return q6.c;
            case 8:
                MainActivity mainActivity7 = (MainActivity) this.b;
                mainActivity7.k = "Team";
                mainActivity7.B0();
                return q6.c;
            case 9:
                MainActivity.y((MainActivity) this.b);
                return q6.c;
            case 10:
                boolean z10 = MainActivity.z0;
                ((MainActivity) this.b).U0();
                return q6.c;
            case 11:
                boolean z11 = MainActivity.z0;
                ((MainActivity) this.b).t(true);
                return q6.c;
            case 12:
                boolean z12 = MainActivity.z0;
                MainActivity mainActivity8 = (MainActivity) this.b;
                if (!mainActivity8.isFinishing() && !mainActivity8.isDestroyed()) {
                    LinearLayout linearLayoutW4 = mainActivity8.w();
                    linearLayoutW4.setBackground(mainActivity8.M(-8099670, 20));
                    mainActivity8.o0(linearLayoutW4, 18);
                    linearLayoutW4.setElevation(mainActivity8.B(10));
                    a aVar4 = a.a;
                    mainActivity8.a0(linearLayoutW4, a.f("mod_status_kicker", "MODULES & 100% RAM ENGINE"), 12, mainActivity8.c, true);
                    mainActivity8.a0(linearLayoutW4, a.f("mod_status_title", "Runtime Verification"), 18, mainActivity8.d, true);
                    String strF = a.f("mod_inspecting", "Inspecting device modules & RAM loader...");
                    int i8 = mainActivity8.e;
                    TextView textViewY = mainActivity8.Y(strF, 13, i8, false);
                    textViewY.setSingleLine(false);
                    linearLayoutW4.addView(textViewY);
                    mainActivity8.F(linearLayoutW4, 14);
                    p4 p4Var2 = new p4();
                    Button button4 = new Button(mainActivity8);
                    m0.c("mod_reinstall_btn", "Re-install Modules", button4, false, 14.0f);
                    int i9 = mainActivity8.a;
                    button4.setTextColor(i9);
                    button4.setTypeface(Typeface.DEFAULT_BOLD);
                    button4.setBackground(mainActivity8.N(12));
                    button4.setOnClickListener(new g1(p4Var2, mainActivity8, 3));
                    linearLayoutW4.addView(button4, new LinearLayout.LayoutParams(-1, mainActivity8.B(46)));
                    mainActivity8.F(linearLayoutW4, 8);
                    Button button5 = new Button(mainActivity8);
                    m0.c("btn_close", "Close", button5, false, 14.0f);
                    button5.setTextColor(i8);
                    GradientDrawable gradientDrawableP3 = mainActivity8.p(i9, 12);
                    gradientDrawableP3.setStroke(mainActivity8.B(1), -11451810);
                    button5.setBackground(gradientDrawableP3);
                    button5.setOnClickListener(new m1(p4Var2, 0));
                    linearLayoutW4.addView(button5, new LinearLayout.LayoutParams(-1, mainActivity8.B(42)));
                    p4Var2.a = mainActivity8.Y0(linearLayoutW4, true);
                    n0 n0Var3 = n0.a;
                    if (n0.d()) {
                        mainActivity8.q("verify_runtime", new JSONObject(), new n1(textViewY, mainActivity8));
                    } else {
                        textViewY.setText(mainActivity8.e0() ? "Runtime is currently booting into RAM. Tap Re-install Modules to re-verify setup." : "Modules are not installed yet. Tap Re-install Modules to set up device packages.");
                    }
                }
                return q6.c;
            case 13:
                boolean z13 = MainActivity.z0;
                MainActivity mainActivity9 = (MainActivity) this.b;
                mainActivity9.m0(SecureRuntime.howToGetKeyUrl(mainActivity9));
                return q6.c;
            case 14:
                boolean z14 = MainActivity.z0;
                MainActivity mainActivity10 = (MainActivity) this.b;
                mainActivity10.m0(SecureRuntime.howToUseAppUrl(mainActivity10));
                return q6.c;
            case 15:
                boolean z15 = MainActivity.z0;
                MainActivity mainActivity11 = (MainActivity) this.b;
                mainActivity11.m0(SecureRuntime.tgContact2(mainActivity11));
                return q6.c;
            case 16:
                boolean z16 = MainActivity.z0;
                MainActivity mainActivity12 = (MainActivity) this.b;
                mainActivity12.m0(SecureRuntime.tgContact1(mainActivity12));
                return q6.c;
            case 17:
                MainActivity mainActivity13 = (MainActivity) this.b;
                MainActivity.z0 = false;
                mainActivity13.v();
                mainActivity13.G();
                return q6.c;
            case 18:
                MainActivity mainActivity14 = (MainActivity) this.b;
                boolean z17 = MainActivity.z0;
                mainActivity14.getClass();
                if (MainActivity.l1()) {
                    JSONObject jSONObjectC = MainActivity.c();
                    if (jSONObjectC == null) {
                        MainActivity.y(mainActivity14);
                    } else {
                        String strOptString5 = jSONObjectC.optString("guild_id");
                        if (jSONObjectC.optBoolean("invalid", false)) {
                            a1.d(strOptString5);
                            String strOptString6 = jSONObjectC.optString("invalid_reason", "");
                            a1.f("optString(...)", strOptString6);
                            mainActivity14.S0(strOptString5, strOptString6);
                        } else {
                            n0 n0Var4 = n0.a;
                            JSONObject jSONObjectOptJSONObject3 = n0.m.optJSONObject("active_guild_incomplete_team");
                            int iX = mainActivity14.x();
                            if (jSONObjectOptJSONObject3 != null || iX <= 0) {
                                String strOptString7 = jSONObjectC.optString("region", "IND");
                                mainActivity14.W = "";
                                mainActivity14.X = false;
                                LinearLayout linearLayout = mainActivity14.N;
                                if (linearLayout != null) {
                                    linearLayout.setVisibility(0);
                                    GradientDrawable gradientDrawableP4 = mainActivity14.p(mainActivity14.b, 16);
                                    gradientDrawableP4.setStroke(mainActivity14.B(1), mainActivity14.c);
                                    linearLayout.setBackground(gradientDrawableP4);
                                }
                                ProgressBar progressBar = mainActivity14.O;
                                if (progressBar != null) {
                                    progressBar.setVisibility(0);
                                }
                                TextView textView = mainActivity14.P;
                                if (textView != null) {
                                    textView.setTextColor(mainActivity14.c);
                                }
                                if (jSONObjectOptJSONObject3 != null) {
                                    iOptInt = jSONObjectOptJSONObject3.optInt("count", 0);
                                    i4 = 1;
                                } else {
                                    i4 = 1;
                                    iOptInt = 0;
                                }
                                int i10 = a1.i(iOptInt + 1, i4, 4);
                                TextView textView2 = mainActivity14.P;
                                if (textView2 != null) {
                                    if (jSONObjectOptJSONObject3 != null) {
                                        strG = "Resuming Team (" + iOptInt + "/4 → Creating #" + i10 + ")...";
                                    } else {
                                        a aVar5 = a.a;
                                        strG = a.g("home_creating_progress", 1);
                                    }
                                    textView2.setText(strG);
                                }
                                TextView textView3 = mainActivity14.Q;
                                if (textView3 != null) {
                                    textView3.setVisibility(0);
                                }
                                TextView textView4 = mainActivity14.Q;
                                if (textView4 != null) {
                                    a aVar6 = a.a;
                                    textView4.setText(a.g("home_generating_guest", Integer.valueOf(i10)));
                                }
                                mainActivity14.C();
                                boolean z18 = BotForegroundService.j;
                                a aVar7 = a.a;
                                q6.a(mainActivity14, a.f("notif_running_bg", "Running in background..."), a.g("notif_creating_acc", Integer.valueOf(i10), 4), 4);
                                Toast.makeText(mainActivity14, a.g("home_creating_toast", strOptString7, strOptString5), 0).show();
                                JSONObject jSONObjectPut = new JSONObject().put("guild_id", strOptString5).put("region", strOptString7);
                                a1.f("put(...)", jSONObjectPut);
                                mainActivity14.q("auto_create_team", jSONObjectPut, new o1(mainActivity14, strOptString5, 1));
                            } else {
                                Toast.makeText(mainActivity14, "Wait " + MainActivity.E(iX) + " before creating another team", 0).show();
                                mainActivity14.m1();
                            }
                        }
                    }
                } else {
                    mainActivity14.G();
                }
                return q6.c;
            case 19:
                boolean z19 = MainActivity.z0;
                MainActivity mainActivity15 = (MainActivity) this.b;
                mainActivity15.getClass();
                if (MainActivity.l1()) {
                    mainActivity15.B0();
                } else {
                    mainActivity15.G();
                }
                return q6.c;
            case 20:
                boolean z20 = MainActivity.z0;
                MainActivity mainActivity16 = (MainActivity) this.b;
                mainActivity16.n0(SecureRuntime.getKeyUrl(mainActivity16));
                return q6.c;
            case 21:
                boolean z21 = MainActivity.z0;
                MainActivity mainActivity17 = (MainActivity) this.b;
                mainActivity17.m0(SecureRuntime.howToGetKeyUrl(mainActivity17));
                return q6.c;
            case 22:
                boolean z22 = MainActivity.z0;
                MainActivity mainActivity18 = (MainActivity) this.b;
                mainActivity18.m0(SecureRuntime.howToUseAppUrl(mainActivity18));
                return q6.c;
            case 23:
                boolean z23 = MainActivity.z0;
                MainActivity mainActivity19 = (MainActivity) this.b;
                mainActivity19.m0(SecureRuntime.tgContact2(mainActivity19));
                return q6.c;
            case Common.MIN_SDK_VERSION /* 24 */:
                boolean z24 = MainActivity.z0;
                MainActivity mainActivity20 = (MainActivity) this.b;
                mainActivity20.m0(SecureRuntime.tgContact1(mainActivity20));
                return q6.c;
            case 25:
                final MainActivity mainActivity21 = (MainActivity) this.b;
                boolean z25 = MainActivity.z0;
                mainActivity21.getClass();
                if (MainActivity.l1()) {
                    JSONObject jSONObjectC2 = MainActivity.c();
                    if (jSONObjectC2 == null) {
                        MainActivity.y(mainActivity21);
                    } else {
                        mainActivity21.l = true;
                        mainActivity21.p0();
                        final String strOptString8 = jSONObjectC2.optString("name", "Guild");
                        final String strOptString9 = jSONObjectC2.optString("guild_id");
                        final String strOptString10 = jSONObjectC2.optString("region", "IND");
                        final boolean zOptBoolean = jSONObjectC2.optBoolean("invalid", false);
                        final String strOptString11 = jSONObjectC2.optString("invalid_reason", "");
                        LinearLayout linearLayoutB2 = m0.b(mainActivity21, 0, 16);
                        a aVar8 = a.a;
                        linearLayoutB2.addView(mainActivity21.f1(a.f("btn_back_team", "Back to Team"), new l1(mainActivity21, i5)));
                        linearLayoutB2.addView(new View(mainActivity21), new LinearLayout.LayoutParams(0, 1, 1.0f));
                        TextView textViewY2 = mainActivity21.Y(strOptString10 + " · " + strOptString8, 11, mainActivity21.a, true);
                        a1.d(strOptString10);
                        textViewY2.setBackground(mainActivity21.p(mainActivity21.J0(strOptString10), 99));
                        textViewY2.setPadding(mainActivity21.B(10), mainActivity21.B(5), mainActivity21.B(10), mainActivity21.B(5));
                        textViewY2.setMaxLines(1);
                        textViewY2.setEllipsize(TextUtils.TruncateAt.END);
                        LinearLayout.LayoutParams layoutParams4 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams4.setMarginStart(mainActivity21.B(8));
                        linearLayoutB2.addView(textViewY2, layoutParams4);
                        LinearLayout linearLayoutJ = mainActivity21.J();
                        LinearLayout.LayoutParams layoutParams5 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams5.bottomMargin = mainActivity21.B(12);
                        linearLayoutJ.addView(linearLayoutB2, layoutParams5);
                        n0 n0Var5 = n0.a;
                        mainActivity21.g1(n0.m);
                        mainActivity21.a0(mainActivity21.J(), a.f("imp_title", "Build your roster"), 28, mainActivity21.d, true);
                        mainActivity21.a0(mainActivity21.J(), a.g("imp_target_guild", strOptString8, strOptString10, strOptString9), 14, mainActivity21.c, true);
                        mainActivity21.a0(mainActivity21.J(), a.g("imp_desc", strOptString9), 13, mainActivity21.e, false);
                        mainActivity21.F(mainActivity21.J(), 10);
                        if (zOptBoolean) {
                            LinearLayout linearLayoutW5 = mainActivity21.w();
                            GradientDrawable gradientDrawableP5 = mainActivity21.p(Color.argb(60, 195, 45, 70), 14);
                            gradientDrawableP5.setStroke(mainActivity21.B(1), Color.rgb(255, 110, 130));
                            linearLayoutW5.setBackground(gradientDrawableP5);
                            mainActivity21.o0(linearLayoutW5, 14);
                            linearLayoutW5.addView(mainActivity21.Y("INVALID GUILD ID — BUILD TEAM LOCKED", 12, Color.rgb(255, 120, 140), true));
                            mainActivity21.F(linearLayoutW5, 4);
                            TextView textViewY3 = mainActivity21.Y("Both Manual Entry and Paste Version are disabled until you change this invalid Guild ID or delete the guild.", 13, mainActivity21.d, false);
                            textViewY3.setSingleLine(false);
                            linearLayoutW5.addView(textViewY3);
                            mainActivity21.F(linearLayoutW5, 10);
                            Button button6 = new Button(mainActivity21);
                            m0.c("guild_change_id_btn", "Change Guild ID", button6, false, 14.0f);
                            button6.setTextColor(mainActivity21.a);
                            button6.setTypeface(Typeface.DEFAULT_BOLD);
                            button6.setBackground(mainActivity21.N(12));
                            button6.setOnClickListener(new l2(0, jSONObjectC2, mainActivity21));
                            button6.setOnTouchListener(new s0(1));
                            linearLayoutW5.addView(button6, new LinearLayout.LayoutParams(-1, mainActivity21.B(42)));
                            LinearLayout linearLayoutJ2 = mainActivity21.J();
                            LinearLayout.LayoutParams layoutParams6 = new LinearLayout.LayoutParams(-1, -2);
                            layoutParams6.bottomMargin = mainActivity21.B(10);
                            linearLayoutJ2.addView(linearLayoutW5, layoutParams6);
                        }
                        TextView textViewY4 = mainActivity21.Y("", 13, Color.rgb(255, 200, 125), true);
                        GradientDrawable gradientDrawableP6 = mainActivity21.p(mainActivity21.b, 12);
                        gradientDrawableP6.setStroke(mainActivity21.B(1), Color.rgb(180, 130, 70));
                        textViewY4.setBackground(gradientDrawableP6);
                        textViewY4.setPadding(mainActivity21.B(12), mainActivity21.B(9), mainActivity21.B(12), mainActivity21.B(9));
                        textViewY4.setVisibility(8);
                        textViewY4.setSingleLine(false);
                        mainActivity21.T = textViewY4;
                        LinearLayout linearLayoutJ3 = mainActivity21.J();
                        LinearLayout.LayoutParams layoutParams7 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams7.bottomMargin = mainActivity21.B(8);
                        linearLayoutJ3.addView(textViewY4, layoutParams7);
                        mainActivity21.m1();
                        final p4 p4Var3 = new p4();
                        p4Var3.a = strOptString10;
                        LinearLayout linearLayoutR = mainActivity21.r();
                        mainActivity21.a0(linearLayoutR, a.f("imp_team_srv", "TEAM SERVER"), 12, mainActivity21.c, true);
                        LinearLayout linearLayoutB3 = m0.b(mainActivity21, 0, 16);
                        GradientDrawable gradientDrawableP7 = mainActivity21.p(mainActivity21.a, 12);
                        gradientDrawableP7.setStroke(mainActivity21.B(1), -10135693);
                        linearLayoutB3.setBackground(gradientDrawableP7);
                        linearLayoutB3.setPadding(mainActivity21.B(14), mainActivity21.B(11), mainActivity21.B(14), mainActivity21.B(11));
                        Object obj = p4Var3.a;
                        a1.f("element", obj);
                        final TextView textViewY5 = mainActivity21.Y(mainActivity21.K0((String) obj), 15, mainActivity21.d, true);
                        Object obj2 = p4Var3.a;
                        a1.f("element", obj2);
                        final TextView textViewY6 = mainActivity21.Y((String) obj2, 11, mainActivity21.a, true);
                        Object obj3 = p4Var3.a;
                        a1.f("element", obj3);
                        textViewY6.setBackground(mainActivity21.p(mainActivity21.J0((String) obj3), 8));
                        textViewY6.setPadding(mainActivity21.B(9), mainActivity21.B(4), mainActivity21.B(9), mainActivity21.B(4));
                        LinearLayout.LayoutParams layoutParams8 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams8.setMarginEnd(mainActivity21.B(8));
                        linearLayoutB3.addView(textViewY5, layoutParams8);
                        LinearLayout.LayoutParams layoutParams9 = new LinearLayout.LayoutParams(-2, -2);
                        layoutParams9.setMarginEnd(mainActivity21.B(8));
                        linearLayoutB3.addView(textViewY6, layoutParams9);
                        linearLayoutB3.addView(new z3(mainActivity21, mainActivity21.c, 0), new LinearLayout.LayoutParams(mainActivity21.B(15), mainActivity21.B(15)));
                        final TextView textViewY7 = mainActivity21.Y("", 13, Color.rgb(255, 160, 110), false);
                        final Button button7 = new Button(mainActivity21);
                        m0.c("imp_change_guild", "Change Guild", button7, false, 14.0f);
                        button7.setTypeface(Typeface.DEFAULT_BOLD);
                        button7.setTextColor(mainActivity21.a);
                        button7.setBackground(mainActivity21.p(mainActivity21.c, 12));
                        button7.setVisibility(8);
                        button7.setOnClickListener(new w1(mainActivity21, 3));
                        final LinkedHashSet linkedHashSet = new LinkedHashSet();
                        JSONArray jSONArrayD2 = MainActivity.d();
                        int length2 = jSONArrayD2.length();
                        int i11 = 0;
                        while (i11 < length2) {
                            int i12 = length2;
                            JSONArray jSONArray = jSONArrayD2;
                            JSONArray jSONArrayOptJSONArray = jSONArrayD2.getJSONObject(i11).optJSONArray("members");
                            if (jSONArrayOptJSONArray == null) {
                                jSONArrayOptJSONArray = new JSONArray();
                            }
                            int length3 = jSONArrayOptJSONArray.length();
                            LinearLayout linearLayout2 = linearLayoutR;
                            int i13 = 0;
                            while (i13 < length3) {
                                JSONArray jSONArray2 = jSONArrayOptJSONArray;
                                String strOptString12 = jSONArrayOptJSONArray.getJSONObject(i13).optString("uid");
                                a1.f("optString(...)", strOptString12);
                                linkedHashSet.add(strOptString12);
                                i13++;
                                length3 = length3;
                                jSONArrayOptJSONArray = jSONArray2;
                            }
                            i11++;
                            length2 = i12;
                            jSONArrayD2 = jSONArray;
                            linearLayoutR = linearLayout2;
                        }
                        LinearLayout linearLayout3 = linearLayoutR;
                        final p4 p4Var4 = new p4();
                        p4Var4.a = "manual";
                        final LinearLayout linearLayout4 = new LinearLayout(mainActivity21);
                        linearLayout4.setOrientation(0);
                        GradientDrawable gradientDrawableP8 = mainActivity21.p(mainActivity21.b, 14);
                        gradientDrawableP8.setStroke(mainActivity21.B(1), -10859413);
                        linearLayout4.setBackground(gradientDrawableP8);
                        linearLayout4.setPadding(mainActivity21.B(5), mainActivity21.B(5), mainActivity21.B(5), mainActivity21.B(5));
                        final Button button8 = new Button(mainActivity21);
                        button8.setAllCaps(false);
                        a aVar9 = a.a;
                        button8.setText(a.f("imp_manual_tab", "Manual Entry"));
                        button8.setTextSize(14.0f);
                        Typeface typeface = Typeface.DEFAULT_BOLD;
                        button8.setTypeface(typeface);
                        final Button button9 = new Button(mainActivity21);
                        button9.setAllCaps(false);
                        button9.setText(a.f("imp_paste_tab", "Paste Version"));
                        button9.setTextSize(14.0f);
                        button9.setTypeface(typeface);
                        LinearLayout.LayoutParams layoutParams10 = new LinearLayout.LayoutParams(0, mainActivity21.B(42), 1.0f);
                        layoutParams10.setMarginEnd(mainActivity21.B(5));
                        linearLayout4.addView(button8, layoutParams10);
                        linearLayout4.addView(button9, new LinearLayout.LayoutParams(0, mainActivity21.B(42), 1.0f));
                        LinearLayout linearLayoutJ4 = mainActivity21.J();
                        LinearLayout.LayoutParams layoutParams11 = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams11.topMargin = mainActivity21.B(10);
                        layoutParams11.bottomMargin = mainActivity21.B(12);
                        linearLayoutJ4.addView(linearLayout4, layoutParams11);
                        final LinearLayout linearLayoutW6 = mainActivity21.w();
                        mainActivity21.J().addView(linearLayoutW6);
                        final LinearLayout linearLayoutW7 = mainActivity21.w();
                        linearLayoutW7.setVisibility(8);
                        mainActivity21.J().addView(linearLayoutW7);
                        LinearLayout linearLayoutW8 = mainActivity21.w();
                        final ArrayList arrayList = new ArrayList();
                        final TextView textViewY8 = mainActivity21.Y("", 14, mainActivity21.c, true);
                        final p4 p4Var5 = new p4();
                        final p4 p4Var6 = new p4();
                        p4 p4Var7 = new p4();
                        final p4 p4Var8 = new p4();
                        p4Var8.a = new m2();
                        button8.setOnClickListener(new View.OnClickListener() { // from class: o.o2
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                boolean z26 = MainActivity.z0;
                                p4 p4Var9 = p4Var4;
                                p4Var9.a = "manual";
                                p4 p4Var10 = p4Var3;
                                String str6 = strOptString10;
                                LinearLayout linearLayout5 = linearLayout4;
                                LinearLayout linearLayout6 = linearLayoutW6;
                                LinearLayout linearLayout7 = linearLayoutW7;
                                Button button10 = button8;
                                Button button11 = button9;
                                MainActivity mainActivity22 = mainActivity21;
                                MainActivity.k0(p4Var10, str6, linearLayout5, linearLayout6, linearLayout7, p4Var9, button10, mainActivity22, button11);
                                MainActivity.j0(arrayList, p4Var10, str6, textViewY7, strOptString8, textViewY8, mainActivity22, zOptBoolean, p4Var5, linkedHashSet);
                            }
                        });
                        button9.setOnClickListener(new View.OnClickListener() { // from class: o.p2
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                boolean z26 = MainActivity.z0;
                                p4 p4Var9 = p4Var4;
                                p4Var9.a = "paste";
                                MainActivity.k0(p4Var3, strOptString10, linearLayout4, linearLayoutW6, linearLayoutW7, p4Var9, button8, mainActivity21, button9);
                                ((Function0) p4Var8.a).invoke();
                            }
                        });
                        linearLayoutB3.setOnClickListener(new View.OnClickListener() { // from class: o.q2
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                boolean z26 = MainActivity.z0;
                                final p4 p4Var9 = p4Var3;
                                Object obj4 = p4Var9.a;
                                a1.f("element", obj4);
                                String str6 = (String) obj4;
                                a aVar10 = a.a;
                                String strF2 = a.f("srv_select_team", "Select Team Server");
                                final String str7 = strOptString10;
                                final TextView textView5 = textViewY5;
                                final TextView textView6 = textViewY6;
                                final p4 p4Var10 = p4Var6;
                                final Button button10 = button7;
                                final p4 p4Var11 = p4Var8;
                                final LinearLayout linearLayout5 = linearLayout4;
                                final LinearLayout linearLayout6 = linearLayoutW6;
                                final LinearLayout linearLayout7 = linearLayoutW7;
                                final p4 p4Var12 = p4Var4;
                                final Button button11 = button8;
                                final Button button12 = button9;
                                final ArrayList arrayList2 = arrayList;
                                final TextView textView7 = textViewY7;
                                final TextView textView8 = textViewY8;
                                final p4 p4Var13 = p4Var5;
                                final LinkedHashSet linkedHashSet2 = linkedHashSet;
                                final MainActivity mainActivity22 = mainActivity21;
                                final String str8 = strOptString8;
                                final boolean z27 = zOptBoolean;
                                mainActivity22.V0(str6, strF2, new Function1() { // from class: o.x2
                                    @Override // kotlin.jvm.functions.Function1
                                    public final Object invoke(Object obj5) {
                                        String str9 = (String) obj5;
                                        boolean z28 = MainActivity.z0;
                                        a1.g("picked", str9);
                                        p4 p4Var14 = p4Var9;
                                        p4Var14.a = str9;
                                        String str10 = str7;
                                        TextView textView9 = textView5;
                                        TextView textView10 = textView6;
                                        p4 p4Var15 = p4Var10;
                                        Button button13 = button10;
                                        p4 p4Var16 = p4Var11;
                                        LinearLayout linearLayout8 = linearLayout5;
                                        LinearLayout linearLayout9 = linearLayout6;
                                        LinearLayout linearLayout10 = linearLayout7;
                                        p4 p4Var17 = p4Var12;
                                        Button button14 = button11;
                                        Button button15 = button12;
                                        ArrayList arrayList3 = arrayList2;
                                        TextView textView11 = textView7;
                                        TextView textView12 = textView8;
                                        p4 p4Var18 = p4Var13;
                                        MainActivity.l0(button13, button14, button15, linearLayout8, linearLayout9, linearLayout10, textView9, textView10, textView11, textView12, str10, str8, arrayList3, linkedHashSet2, p4Var14, p4Var15, p4Var16, p4Var17, p4Var18, mainActivity22, z27);
                                        return q6.c;
                                    }
                                });
                            }
                        });
                        linearLayout3.addView(linearLayoutB3, new LinearLayout.LayoutParams(-1, -2));
                        linearLayout3.addView(textViewY7);
                        LinearLayout.LayoutParams layoutParams12 = new LinearLayout.LayoutParams(-1, mainActivity21.B(44));
                        layoutParams12.topMargin = mainActivity21.B(10);
                        linearLayout3.addView(button7, layoutParams12);
                        d4 d4Var = new d4(arrayList, p4Var3, strOptString10, textViewY7, strOptString8, textViewY8, mainActivity21, zOptBoolean, p4Var5, linkedHashSet);
                        Object obj4 = p4Var3.a;
                        mainActivity21.S = (String) obj4;
                        Button buttonA = mainActivity21.a(linearLayoutW6, a.g("home_auto_create", obj4), false, new f2(p4Var3, strOptString10, mainActivity21));
                        p4Var6.a = buttonA;
                        mainActivity21.R = buttonA;
                        mainActivity21.m1();
                        linearLayoutW6.addView(linearLayoutW8);
                        mainActivity21.a(linearLayoutW6, a.f("imp_add_four", "+   Add another four accounts"), false, new i2(arrayList, mainActivity21, linearLayoutW8, d4Var, p4Var3, strOptString10, textViewY7, strOptString8, textViewY8, zOptBoolean, p4Var5, linkedHashSet));
                        linearLayoutW6.addView(textViewY8);
                        mainActivity21.F(linearLayoutW6, 10);
                        p4Var5.a = mainActivity21.a(linearLayoutW6, a.f("imp_check_create", "Check & Create Teams"), true, new i2(mainActivity21, zOptBoolean, strOptString9, strOptString11, arrayList, p4Var3, strOptString10, textViewY7, strOptString8, textViewY8, p4Var5, linkedHashSet));
                        LinearLayout linearLayoutW9 = mainActivity21.w();
                        GradientDrawable gradientDrawableP9 = mainActivity21.p(mainActivity21.b, 18);
                        gradientDrawableP9.setStroke(mainActivity21.B(1), -10859413);
                        linearLayoutW9.setBackground(gradientDrawableP9);
                        mainActivity21.o0(linearLayoutW9, 16);
                        linearLayoutW7.addView(linearLayoutW9);
                        mainActivity21.a0(linearLayoutW9, a.f("imp_paste_hdr", "PASTE ACCOUNTS (UID:PASSWORD)"), 12, mainActivity21.c, true);
                        mainActivity21.a0(linearLayoutW9, a.f("imp_paste_desc", "Enter or paste accounts in multiples of 4 (4, 8, 12, 16...). One UID:PASSWORD per line."), 13, mainActivity21.e, false);
                        mainActivity21.F(linearLayoutW9, 10);
                        LinearLayout linearLayout5 = new LinearLayout(mainActivity21);
                        linearLayout5.setOrientation(0);
                        Button button10 = new Button(mainActivity21);
                        button10.setAllCaps(false);
                        button10.setText(a.f("imp_paste_clip", "Paste from Clipboard"));
                        button10.setTextSize(13.0f);
                        button10.setTypeface(typeface);
                        button10.setBackground(mainActivity21.p(mainActivity21.c, 10));
                        button10.setTextColor(mainActivity21.a);
                        Button button11 = new Button(mainActivity21);
                        button11.setAllCaps(false);
                        button11.setText(a.f("btn_clear", "Clear"));
                        button11.setTextSize(13.0f);
                        GradientDrawable gradientDrawableP10 = mainActivity21.p(mainActivity21.a, 10);
                        gradientDrawableP10.setStroke(mainActivity21.B(1), -10135693);
                        button11.setBackground(gradientDrawableP10);
                        button11.setTextColor(mainActivity21.e);
                        LinearLayout.LayoutParams layoutParams13 = new LinearLayout.LayoutParams(0, mainActivity21.B(38), 2.0f);
                        layoutParams13.setMarginEnd(mainActivity21.B(8));
                        linearLayout5.addView(button10, layoutParams13);
                        linearLayout5.addView(button11, new LinearLayout.LayoutParams(0, mainActivity21.B(38), 1.0f));
                        linearLayoutW9.addView(linearLayout5);
                        mainActivity21.F(linearLayoutW9, 10);
                        final EditText editText = new EditText(mainActivity21);
                        editText.setHint("1000000001:PASS_EXAMPLE_1\n1000000002:PASS_EXAMPLE_2\n1000000003:PASS_EXAMPLE_3\n1000000004:PASS_EXAMPLE_4");
                        editText.setMinLines(7);
                        editText.setMaxLines(14);
                        editText.setGravity(8388659);
                        editText.setInputType(655361);
                        editText.setTypeface(Typeface.MONOSPACE);
                        editText.setTextSize(13.0f);
                        editText.setTextColor(mainActivity21.d);
                        editText.setHintTextColor(Color.argb(120, 202, 185, 208));
                        GradientDrawable gradientDrawableP11 = mainActivity21.p(mainActivity21.a, 14);
                        gradientDrawableP11.setStroke(mainActivity21.B(1), -10135693);
                        editText.setBackground(gradientDrawableP11);
                        editText.setPadding(mainActivity21.B(14), mainActivity21.B(12), mainActivity21.B(14), mainActivity21.B(12));
                        editText.setImportantForAutofill(2);
                        linearLayoutW9.addView(editText, new LinearLayout.LayoutParams(-1, -2));
                        mainActivity21.F(linearLayoutW9, 10);
                        LinearLayout linearLayoutW10 = mainActivity21.w();
                        GradientDrawable gradientDrawableP12 = mainActivity21.p(mainActivity21.a, 12);
                        gradientDrawableP12.setStroke(mainActivity21.B(1), -10859413);
                        linearLayoutW10.setBackground(gradientDrawableP12);
                        mainActivity21.o0(linearLayoutW10, 12);
                        TextView textViewY9 = mainActivity21.Y(a.f("imp_paste_wait", "Waiting for accounts... Format: UID:PASSWORD (4, 8, 12, 16...)"), 13, mainActivity21.e, true);
                        TextView textViewY10 = mainActivity21.Y(a.f("imp_paste_ex", "Example: 1000000001:PASS_EXAMPLE_1"), 12, mainActivity21.e, false);
                        linearLayoutW10.addView(textViewY9);
                        linearLayoutW10.addView(textViewY10);
                        linearLayoutW9.addView(linearLayoutW10);
                        mainActivity21.F(linearLayoutW7, 12);
                        p4Var7.a = mainActivity21.a(linearLayoutW7, a.f("imp_check_create", "Check & Create Teams"), true, new Function0() { // from class: o.h2
                            @Override // kotlin.jvm.functions.Function0
                            public final Object invoke() throws JSONException {
                                boolean z26 = MainActivity.z0;
                                MainActivity mainActivity22 = mainActivity21;
                                mainActivity22.getClass();
                                if (MainActivity.l1()) {
                                    boolean z27 = zOptBoolean;
                                    String str6 = strOptString9;
                                    if (z27) {
                                        a1.d(str6);
                                        String str7 = strOptString11;
                                        a1.d(str7);
                                        mainActivity22.S0(str6, str7);
                                    } else {
                                        int iX2 = mainActivity22.x();
                                        if (iX2 > 0) {
                                            Toast.makeText(mainActivity22, "Wait " + MainActivity.E(iX2) + " before creating another team", 0).show();
                                        } else {
                                            p4 p4Var9 = p4Var8;
                                            if (((Boolean) ((Function0) p4Var9.a).invoke()).booleanValue()) {
                                                EditText editText2 = editText;
                                                List<j4> list = (List) MainActivity.i0(editText2, linkedHashSet).a;
                                                JSONArray jSONArray3 = new JSONArray();
                                                for (j4 j4Var : list) {
                                                    jSONArray3.put(new JSONObject().put("uid", (String) j4Var.a).put("password", (String) j4Var.b));
                                                }
                                                boolean z28 = BotForegroundService.j;
                                                a aVar10 = a.a;
                                                q6.a(mainActivity22, a.f("imp_verifying_bg", "Verifying accounts in background..."), null, 12);
                                                Toast.makeText(mainActivity22, a.g("imp_checking_n_toast", Integer.valueOf(list.size()), str6), 0).show();
                                                JSONObject jSONObjectPut2 = new JSONObject().put("guild_id", str6).put("region", p4Var3.a).put("records", jSONArray3);
                                                a1.f("put(...)", jSONObjectPut2);
                                                mainActivity22.q("create_team_manual", jSONObjectPut2, new f0(editText2, mainActivity22, str6, p4Var9, 2));
                                            }
                                        }
                                    }
                                } else {
                                    mainActivity22.G();
                                }
                                return q6.c;
                            }
                        });
                        p4Var8.a = new i2(p4Var3, strOptString10, mainActivity21, zOptBoolean, textViewY9, textViewY10, linearLayoutW10, strOptString8, strOptString9, p4Var7, editText, linkedHashSet);
                        editText.addTextChangedListener(new c4(p4Var8));
                        if (zOptBoolean) {
                            editText.setEnabled(false);
                            button = button10;
                            button.setEnabled(false);
                            button.setAlpha(0.4f);
                        } else {
                            button = button10;
                        }
                        button.setOnClickListener(new View.OnClickListener() { // from class: o.j2
                            @Override // android.view.View.OnClickListener
                            public final void onClick(View view) {
                                ClipData primaryClip;
                                String string;
                                CharSequence charSequenceCoerceToText;
                                boolean z26 = MainActivity.z0;
                                boolean z27 = zOptBoolean;
                                MainActivity mainActivity22 = mainActivity21;
                                if (z27) {
                                    String str6 = strOptString9;
                                    a1.d(str6);
                                    String str7 = strOptString11;
                                    a1.d(str7);
                                    mainActivity22.S0(str6, str7);
                                    return;
                                }
                                Object systemService = mainActivity22.getSystemService("clipboard");
                                a1.e("null cannot be cast to non-null type android.content.ClipboardManager", systemService);
                                String string2 = null;
                                try {
                                    primaryClip = ((ClipboardManager) systemService).getPrimaryClip();
                                } catch (Throwable unused) {
                                    primaryClip = null;
                                }
                                String str8 = "";
                                if (primaryClip != null && primaryClip.getItemCount() > 0) {
                                    try {
                                        ClipData.Item itemAt = primaryClip.getItemAt(0);
                                        if (itemAt != null && (charSequenceCoerceToText = itemAt.coerceToText(mainActivity22)) != null) {
                                            string2 = charSequenceCoerceToText.toString();
                                        }
                                        if (string2 != null) {
                                            str8 = string2;
                                        }
                                    } catch (Throwable unused2) {
                                    }
                                }
                                if (e6.z(str8)) {
                                    a aVar10 = a.a;
                                    Toast.makeText(mainActivity22, a.f("gate_clipboard_empty", "Clipboard is empty"), 0).show();
                                    return;
                                }
                                EditText editText2 = editText;
                                String string3 = e6.F(editText2.getText().toString()).toString();
                                if (string3.length() == 0) {
                                    string = e6.F(str8).toString();
                                } else {
                                    string = string3 + "\n" + e6.F(str8).toString();
                                }
                                editText2.setText(string);
                                editText2.setSelection(editText2.getText().length());
                                ((Function0) p4Var8.a).invoke();
                            }
                        });
                        button11.setOnClickListener(new k2(editText, p4Var8, 0));
                        MainActivity.h0(arrayList, mainActivity21, linearLayoutW8, d4Var, p4Var3, strOptString10, textViewY7, strOptString8, textViewY8, zOptBoolean, p4Var5, linkedHashSet);
                        MainActivity.k0(p4Var3, strOptString10, linearLayout4, linearLayoutW6, linearLayoutW7, p4Var4, button8, mainActivity21, button9);
                        MainActivity.l0(button7, button8, button9, linearLayout4, linearLayoutW6, linearLayoutW7, textViewY5, textViewY6, textViewY7, textViewY8, strOptString10, strOptString8, arrayList, linkedHashSet, p4Var3, p4Var6, p4Var8, p4Var4, p4Var5, mainActivity21, zOptBoolean);
                    }
                } else {
                    mainActivity21.G();
                }
                return q6.c;
            case 26:
                MainActivity mainActivity22 = (MainActivity) this.b;
                AlertDialog alertDialog = mainActivity22.d0;
                if (alertDialog != null) {
                    alertDialog.dismiss();
                }
                Iterator it2 = m.t(new Intent("android.settings.PRIVATE_DNS_SETTINGS"), new Intent("android.settings.WIRELESS_SETTINGS"), new Intent("android.settings.SETTINGS")).iterator();
                while (true) {
                    if (!it2.hasNext()) {
                        Toast.makeText(mainActivity22, "Open Settings > Network & Internet > Private DNS", 1).show();
                        break;
                    }
                    mainActivity22.startActivity((Intent) it2.next());
                    break;
                }
                return q6.c;
            case 27:
                AlertDialog alertDialog2 = ((MainActivity) this.b).d0;
                if (alertDialog2 != null) {
                    alertDialog2.dismiss();
                }
                return q6.c;
            case 28:
                boolean z26 = MainActivity.z0;
                return ((MainActivity) this.b).getSharedPreferences("preview", 0);
            default:
                boolean z27 = FloatingOverlayService.x;
                ((FloatingOverlayService) this.b).l();
                return q6.c;
        }
    }
}
