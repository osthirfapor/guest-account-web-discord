package o;

import android.content.Context;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.widget.Button;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.Arrays;
import kotlin.jvm.functions.Function0;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;
import studio.guild.preview.R;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class r2 implements Function0 {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ int c;

    public /* synthetic */ r2(MainActivity mainActivity, int i, int i2) {
        this.a = i2;
        this.b = mainActivity;
        this.c = i;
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
    @Override // kotlin.jvm.functions.Function0
    public final Object invoke() throws JSONException {
        int i;
        JSONObject jSONObject;
        String strOptString;
        String strOptString2;
        int i2 = 8;
        switch (this.a) {
            case 0:
                MainActivity mainActivity = this.b;
                int i3 = this.c;
                boolean z = MainActivity.z0;
                mainActivity.M0(i3);
                n0 n0Var = n0.a;
                n0.l = i3;
                mainActivity.K().edit().putInt("mc_timer_tid", i3).putLong("mc_timer_start_ms", System.currentTimeMillis()).apply();
                mainActivity.C();
                Context applicationContext = mainActivity.getApplicationContext();
                a1.f("getApplicationContext(...)", applicationContext);
                n0.h(applicationContext, i3, new t1(mainActivity, 6));
                mainActivity.o1();
                break;
            default:
                boolean z2 = MainActivity.z0;
                MainActivity mainActivity2 = this.b;
                mainActivity2.getClass();
                if (MainActivity.l1()) {
                    JSONArray jSONArrayD = MainActivity.d();
                    int length = jSONArrayD.length();
                    int i4 = 0;
                    while (true) {
                        i = this.c;
                        if (i4 >= length) {
                            jSONObject = null;
                            break;
                        }
                        jSONObject = jSONArrayD.getJSONObject(i4);
                        if (jSONObject.optInt("id") == i) {
                            break;
                        }
                        i4++;
                    }
                    JSONObject jSONObject2 = jSONObject;
                    if (jSONObject2 == null) {
                        mainActivity2.k = "Team";
                        mainActivity2.B0();
                    } else {
                        mainActivity2.l = true;
                        mainActivity2.p0();
                        JSONObject jSONObjectC = MainActivity.c();
                        int iI1 = MainActivity.i1(jSONObject2);
                        String str = "Guild";
                        if (jSONObjectC != null && (strOptString2 = jSONObjectC.optString("name", "Guild")) != null) {
                            str = strOptString2;
                        }
                        String str2 = "—";
                        if (jSONObjectC != null && (strOptString = jSONObjectC.optString("guild_id", "—")) != null) {
                            str2 = strOptString;
                        }
                        String strOptString3 = jSONObject2.optString("guild_id", str2);
                        String strOptString4 = jSONObject2.optString("region", "IND");
                        LinearLayout linearLayoutB = m0.b(mainActivity2, 0, 16);
                        a aVar = a.a;
                        linearLayoutB.addView(mainActivity2.f1(a.f("btn_back_team", "Back to Team"), new l1(mainActivity2, i2)));
                        LinearLayout linearLayoutJ = mainActivity2.J();
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, -2);
                        layoutParams.bottomMargin = mainActivity2.B(10);
                        linearLayoutJ.addView(linearLayoutB, layoutParams);
                        LinearLayout linearLayout = new LinearLayout(mainActivity2);
                        linearLayout.setOrientation(0);
                        linearLayout.setGravity(16);
                        LinearLayout linearLayoutW = mainActivity2.w();
                        String strG = a.g("team_details_title", Integer.valueOf(iI1));
                        int i5 = mainActivity2.d;
                        linearLayoutW.addView(mainActivity2.Y(strG, 26, i5, true));
                        String strG2 = a.g("team_guild_uid_srv", str, strOptString3, strOptString4);
                        int i6 = mainActivity2.c;
                        linearLayoutW.addView(mainActivity2.Y(strG2, 14, i6, true));
                        LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(0, -2, 1.0f);
                        layoutParams2.setMarginEnd(mainActivity2.B(10));
                        linearLayout.addView(linearLayoutW, layoutParams2);
                        String str3 = strOptString4;
                        String str4 = "region";
                        linearLayout.addView(mainActivity2.S(R.drawable.ic_delete, Color.rgb(255, 115, 138), mainActivity2.b, Color.rgb(165, 75, 95), 38, new d3(mainActivity2, iI1, strOptString4, i, 0)));
                        mainActivity2.J().addView(linearLayout);
                        mainActivity2.F(mainActivity2.J(), 10);
                        LinearLayout linearLayoutR = mainActivity2.r();
                        linearLayoutR.setBackground(mainActivity2.M(-8231258, 20));
                        LinearLayout linearLayout2 = new LinearLayout(mainActivity2);
                        linearLayout2.setOrientation(0);
                        linearLayout2.setGravity(16);
                        String strOptString5 = jSONObject2.optString("status", "IDLE");
                        a1.f("optString(...)", strOptString5);
                        TextView textViewY = mainActivity2.Y(strOptString5, 11, i5, true);
                        textViewY.setBackground(mainActivity2.p(-11451810, 8));
                        textViewY.setPadding(mainActivity2.B(10), mainActivity2.B(4), mainActivity2.B(10), mainActivity2.B(4));
                        mainActivity2.p.put(Integer.valueOf(i), textViewY);
                        linearLayout2.addView(textViewY);
                        linearLayoutR.addView(linearLayout2);
                        mainActivity2.F(linearLayoutR, 8);
                        TextView textViewY2 = mainActivity2.Y(a.g("team_stats_line", Integer.valueOf(jSONObject2.optInt("matches_started", 0)), Integer.valueOf(jSONObject2.optInt("matches_completed", 0)), Integer.valueOf(jSONObject2.optInt("groups_created", 0))), 13, i6, true);
                        mainActivity2.q.put(Integer.valueOf(i), textViewY2);
                        linearLayoutR.addView(textViewY2);
                        int iOptInt = jSONObject2.optInt("uptime_sec", 0);
                        String strG3 = a.g("team_fail_up", Integer.valueOf(jSONObject2.optInt("fail_count", 0)), String.format("%02d:%02d:%02d", Arrays.copyOf(new Object[]{Integer.valueOf(iOptInt / 3600), Integer.valueOf((iOptInt / 60) % 60), Integer.valueOf(iOptInt % 60)}, 3)));
                        int i7 = mainActivity2.e;
                        linearLayoutR.addView(mainActivity2.Y(strG3, 12, i7, false));
                        mainActivity2.F(linearLayoutR, 12);
                        FrameLayout frameLayout = new FrameLayout(mainActivity2);
                        Button button = new Button(mainActivity2);
                        m0.c("btn_play", "Play", button, false, 14.0f);
                        int i8 = mainActivity2.a;
                        button.setTextColor(i8);
                        Typeface typeface = Typeface.DEFAULT_BOLD;
                        button.setTypeface(typeface);
                        button.setBackground(mainActivity2.N(12));
                        button.setOnClickListener(new v1(mainActivity2, i, 1));
                        Button button2 = new Button(mainActivity2);
                        m0.c("btn_stop", "Stop", button2, false, 14.0f);
                        button2.setTextColor(Color.rgb(255, 130, 130));
                        button2.setTypeface(typeface);
                        GradientDrawable gradientDrawableP = mainActivity2.p(i8, 12);
                        gradientDrawableP.setStroke(mainActivity2.B(1), Color.rgb(185, 85, 85));
                        button2.setBackground(gradientDrawableP);
                        button2.setOnClickListener(new w1(mainActivity2, i, 6));
                        mainActivity2.s.put(Integer.valueOf(i), button);
                        mainActivity2.t.put(Integer.valueOf(i), button2);
                        frameLayout.addView(button, new FrameLayout.LayoutParams(-1, mainActivity2.B(44)));
                        frameLayout.addView(button2, new FrameLayout.LayoutParams(-1, mainActivity2.B(44)));
                        linearLayoutR.addView(frameLayout, new LinearLayout.LayoutParams(-1, mainActivity2.B(44)));
                        String str5 = "optString(...)";
                        mainActivity2.a0(mainActivity2.J(), a.g("team_accounts_hdr", Integer.valueOf(iI1)), 18, mainActivity2.d, true);
                        ArrayList arrayList = new ArrayList();
                        JSONArray jSONArrayOptJSONArray = jSONObject2.optJSONArray("members");
                        if (jSONArrayOptJSONArray == null) {
                            jSONArrayOptJSONArray = new JSONArray();
                        }
                        JSONArray jSONArray = jSONArrayOptJSONArray;
                        int length2 = jSONArray.length();
                        int i9 = 0;
                        while (i9 < length2) {
                            JSONObject jSONObject3 = jSONArray.getJSONObject(i9);
                            LinearLayout linearLayoutR2 = mainActivity2.r();
                            linearLayoutR2.setBackground(mainActivity2.I0(-8954470, 16));
                            int i10 = i9 + 1;
                            String strOptString6 = jSONObject3.optString("name", "Guest " + i10);
                            a1.f(str5, strOptString6);
                            String str6 = str5;
                            mainActivity2.a0(linearLayoutR2, strOptString6, 17, mainActivity2.d, true);
                            a aVar2 = a.a;
                            String strOptString7 = jSONObject3.optString("uid");
                            String str7 = str3;
                            String str8 = str4;
                            mainActivity2.a0(linearLayoutR2, a.g("team_uid_srv", strOptString7, jSONObject3.optString(str8, str7)), 13, mainActivity2.c, false);
                            TextView textViewY3 = mainActivity2.Y(a.g("team_acc_status", jSONObject3.optString("status", "IDLE"), Integer.valueOf(jSONObject3.optInt("matches", 0))), 12, i7, false);
                            arrayList.add(textViewY3);
                            linearLayoutR2.addView(textViewY3);
                            str5 = str6;
                            i9 = i10;
                            str4 = str8;
                            str3 = str7;
                        }
                        mainActivity2.r.put(Integer.valueOf(i), arrayList);
                        mainActivity2.o1();
                    }
                } else {
                    mainActivity2.G();
                }
                break;
        }
        return q6.c;
    }
}
