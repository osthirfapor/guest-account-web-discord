package o;

import android.graphics.Color;
import android.graphics.drawable.GradientDrawable;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import android.widget.Toast;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.BotForegroundService;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i2 implements Function0 {
    public final /* synthetic */ int a = 1;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ p4 d;
    public final /* synthetic */ String e;
    public final /* synthetic */ TextView f;
    public final /* synthetic */ String g;
    public final /* synthetic */ TextView h;
    public final /* synthetic */ boolean i;
    public final /* synthetic */ p4 j;
    public final /* synthetic */ LinkedHashSet k;
    public final /* synthetic */ Serializable l;
    public final /* synthetic */ Object m;

    public /* synthetic */ i2(ArrayList arrayList, MainActivity mainActivity, LinearLayout linearLayout, d4 d4Var, p4 p4Var, String str, TextView textView, String str2, TextView textView2, boolean z, p4 p4Var2, LinkedHashSet linkedHashSet) {
        this.l = arrayList;
        this.b = mainActivity;
        this.c = linearLayout;
        this.m = d4Var;
        this.d = p4Var;
        this.e = str;
        this.f = textView;
        this.g = str2;
        this.h = textView2;
        this.i = z;
        this.j = p4Var2;
        this.k = linkedHashSet;
    }

    /* JADX WARN: Code duplicated, block: B:45:0x034f  */
    /* JADX WARN: Code duplicated, block: B:47:0x0358  */
    /* JADX WARN: Code duplicated, block: B:49:0x035c  */
    /* JADX WARN: Code duplicated, block: B:50:0x035f  */
    /* JADX WARN: Code duplicated, block: B:53:0x036a  */
    /* JADX WARN: Code duplicated, block: B:55:0x036f  */
    @Override // kotlin.jvm.functions.Function0
    public final Object invoke() throws JSONException {
        boolean z;
        p4 p4Var;
        Object obj;
        Object obj2;
        float f;
        switch (this.a) {
            case 0:
                p6 p6VarI0 = MainActivity.i0((EditText) this.m, this.k);
                List list = (List) p6VarI0.a;
                p4 p4Var2 = this.d;
                Object obj3 = p4Var2.a;
                String str = this.e;
                boolean zB = a1.b(obj3, str);
                MainActivity mainActivity = this.b;
                int iX = mainActivity.x();
                int iRgb = Color.rgb(120, 235, 175);
                int iRgb2 = Color.rgb(255, 195, 110);
                int iRgb3 = Color.rgb(255, 130, 130);
                TextView textView = this.f;
                TextView textView2 = this.h;
                LinearLayout linearLayout = (LinearLayout) this.c;
                boolean z2 = this.i;
                int i = mainActivity.a;
                int i2 = mainActivity.e;
                if (z2) {
                    textView.setTextColor(iRgb3);
                    a aVar = a.a;
                    textView.setText(a.f("guild_invalid_locked_btn", "Invalid Guild ID — Fix Required"));
                    textView2.setTextColor(i2);
                    textView2.setText("Change or delete the invalid Guild ID first.");
                    GradientDrawable gradientDrawableP = mainActivity.p(i, 12);
                    gradientDrawableP.setStroke(mainActivity.B(1), iRgb3);
                    linearLayout.setBackground(gradientDrawableP);
                } else if (!zB) {
                    textView.setTextColor(iRgb2);
                    a aVar2 = a.a;
                    textView.setText(a.g("imp_paste_mismatch", p4Var2.a, str));
                    textView2.setTextColor(i2);
                    textView2.setText(a.g("imp_paste_switch_srv", str, this.g));
                    GradientDrawable gradientDrawableP2 = mainActivity.p(i, 12);
                    gradientDrawableP2.setStroke(mainActivity.B(1), iRgb2);
                    linearLayout.setBackground(gradientDrawableP2);
                } else if (iX > 0) {
                    textView.setTextColor(iRgb2);
                    textView.setText("Cooldown: Wait ".concat(MainActivity.E(iX)));
                    textView2.setTextColor(i2);
                    textView2.setText("Team creation is locked for 5 minutes after creating a team.");
                    GradientDrawable gradientDrawableP3 = mainActivity.p(i, 12);
                    gradientDrawableP3.setStroke(mainActivity.B(1), iRgb2);
                    linearLayout.setBackground(gradientDrawableP3);
                } else {
                    String str2 = p6VarI0.b;
                    if (str2 != null) {
                        textView.setTextColor(iRgb3);
                        a aVar3 = a.a;
                        textView.setText(a.f("imp_paste_bad_fmt", "Invalid format detected"));
                        textView2.setTextColor(iRgb3);
                        textView2.setText(str2);
                        GradientDrawable gradientDrawableP4 = mainActivity.p(i, 12);
                        gradientDrawableP4.setStroke(mainActivity.B(1), iRgb3);
                        linearLayout.setBackground(gradientDrawableP4);
                    } else {
                        if (!list.isEmpty()) {
                            if (list.size() % 4 != 0) {
                                int size = 4 - (list.size() % 4);
                                textView.setTextColor(iRgb2);
                                a aVar4 = a.a;
                                textView.setText(a.g("imp_paste_add_more", Integer.valueOf(list.size()), Integer.valueOf(size)));
                                textView2.setTextColor(i2);
                                textView2.setText(a.f("imp_paste_multiples", "Accounts must be in multiples of 4 (4, 8, 12, 16...)."));
                                GradientDrawable gradientDrawableP5 = mainActivity.p(i, 12);
                                gradientDrawableP5.setStroke(mainActivity.B(1), iRgb2);
                                linearLayout.setBackground(gradientDrawableP5);
                            } else {
                                int size2 = list.size() / 4;
                                textView.setTextColor(iRgb);
                                a aVar5 = a.a;
                                textView.setText(a.g("imp_paste_verified", Integer.valueOf(list.size()), Integer.valueOf(size2)));
                                textView2.setTextColor(i2);
                                textView2.setText(a.g("imp_paste_tap_create", p4Var2.a, (String) this.l));
                                GradientDrawable gradientDrawableP6 = mainActivity.p(i, 12);
                                gradientDrawableP6.setStroke(mainActivity.B(1), iRgb);
                                linearLayout.setBackground(gradientDrawableP6);
                                z = true;
                            }
                            p4Var = this.j;
                            obj = p4Var.a;
                            if (obj != null) {
                                a1.m("pasteCreateBtn");
                                throw null;
                            }
                            ((Button) obj).setEnabled(z);
                            obj2 = p4Var.a;
                            if (obj2 != null) {
                                a1.m("pasteCreateBtn");
                                throw null;
                            }
                            Button button = (Button) obj2;
                            if (z) {
                                f = 1.0f;
                            } else {
                                f = 0.4f;
                            }
                            button.setAlpha(f);
                            return Boolean.valueOf(z);
                        }
                        textView.setTextColor(i2);
                        a aVar6 = a.a;
                        textView.setText(a.f("imp_paste_wait_short", "Waiting for accounts... (4, 8, 12, 16...)"));
                        textView2.setTextColor(i2);
                        textView2.setText(a.f("imp_paste_fmt_hint", "Format: UID:PASSWORD — tap Paste from Clipboard or type above."));
                        GradientDrawable gradientDrawableP7 = mainActivity.p(i, 12);
                        gradientDrawableP7.setStroke(mainActivity.B(1), -10859413);
                        linearLayout.setBackground(gradientDrawableP7);
                    }
                }
                z = false;
                p4Var = this.j;
                obj = p4Var.a;
                if (obj != null) {
                    a1.m("pasteCreateBtn");
                    throw null;
                }
                ((Button) obj).setEnabled(z);
                obj2 = p4Var.a;
                if (obj2 != null) {
                    a1.m("pasteCreateBtn");
                    throw null;
                }
                Button button2 = (Button) obj2;
                if (z) {
                    f = 1.0f;
                } else {
                    f = 0.4f;
                }
                button2.setAlpha(f);
                return Boolean.valueOf(z);
            case 1:
                MainActivity.h0((ArrayList) this.l, this.b, (LinearLayout) this.c, (d4) this.m, this.d, this.e, this.f, this.g, this.h, this.i, this.j, this.k);
                return q6.c;
            default:
                boolean z3 = MainActivity.z0;
                final MainActivity mainActivity2 = this.b;
                mainActivity2.getClass();
                if (MainActivity.l1()) {
                    final boolean z4 = this.i;
                    final String str3 = this.e;
                    if (z4) {
                        a1.d(str3);
                        String str4 = this.g;
                        a1.d(str4);
                        mainActivity2.S0(str3, str4);
                    } else {
                        int iX2 = mainActivity2.x();
                        if (iX2 > 0) {
                            Toast.makeText(mainActivity2, "Wait " + MainActivity.E(iX2) + " before creating another team", 0).show();
                        } else {
                            final ArrayList<j4> arrayList = (ArrayList) this.c;
                            final p4 p4Var3 = this.d;
                            final String str5 = (String) this.l;
                            final TextView textView3 = this.f;
                            final TextView textView4 = this.h;
                            final p4 p4Var4 = this.j;
                            final LinkedHashSet linkedHashSet = this.k;
                            final String str6 = (String) this.m;
                            if (MainActivity.j0(arrayList, p4Var3, str5, textView3, str6, textView4, mainActivity2, z4, p4Var4, linkedHashSet)) {
                                JSONArray jSONArray = new JSONArray();
                                for (j4 j4Var : arrayList) {
                                    jSONArray.put(new JSONObject().put("uid", e6.F(((EditText) j4Var.a).getText().toString()).toString()).put("password", ((EditText) j4Var.b).getText().toString()));
                                }
                                boolean z5 = BotForegroundService.j;
                                a aVar7 = a.a;
                                q6.a(mainActivity2, a.f("imp_verifying_bg", "Verifying accounts in background..."), null, 12);
                                Toast.makeText(mainActivity2, a.g("imp_checking_toast", str3), 0).show();
                                JSONObject jSONObjectPut = new JSONObject().put("guild_id", str3).put("region", p4Var3.a).put("records", jSONArray);
                                a1.f("put(...)", jSONObjectPut);
                                mainActivity2.q("create_team_manual", jSONObjectPut, new Function1() { // from class: o.c3
                                    @Override // kotlin.jvm.functions.Function1
                                    public final Object invoke(Object obj4) {
                                        MainActivity mainActivity3 = mainActivity2;
                                        String str7 = str3;
                                        ArrayList arrayList2 = arrayList;
                                        p4 p4Var5 = p4Var3;
                                        String str8 = str5;
                                        TextView textView5 = textView3;
                                        String str9 = str6;
                                        TextView textView6 = textView4;
                                        boolean z6 = z4;
                                        p4 p4Var6 = p4Var4;
                                        LinkedHashSet linkedHashSet2 = linkedHashSet;
                                        JSONObject jSONObject = (JSONObject) obj4;
                                        boolean z7 = MainActivity.z0;
                                        a1.g("res", jSONObject);
                                        if (jSONObject.optBoolean("ok", false)) {
                                            mainActivity3.k = "Team";
                                            mainActivity3.B0();
                                        } else {
                                            mainActivity3.getClass();
                                            n0 n0Var = n0.a;
                                            if (n0.m.isNull("running_team_id") && n0.i <= 0) {
                                                boolean z8 = BotForegroundService.j;
                                                q6.b(mainActivity3);
                                            }
                                            if (jSONObject.optBoolean("invalid_guild", false)) {
                                                a1.d(str7);
                                                String strOptString = jSONObject.optString("error", "");
                                                a1.f("optString(...)", strOptString);
                                                mainActivity3.S0(str7, strOptString);
                                            } else if (jSONObject.optInt("cooldown_sec", 0) > 0) {
                                                mainActivity3.U = (((long) jSONObject.optInt("cooldown_sec", 0)) * 1000) + System.currentTimeMillis();
                                                mainActivity3.m1();
                                                MainActivity.j0(arrayList2, p4Var5, str8, textView5, str9, textView6, mainActivity3, z6, p4Var6, linkedHashSet2);
                                                Toast.makeText(mainActivity3, jSONObject.optString("error", "Wait for cooldown"), 0).show();
                                            } else if (!mainActivity3.Q(jSONObject)) {
                                                Toast.makeText(mainActivity3, jSONObject.optString("error", "Error"), 1).show();
                                                mainActivity3.R0(true);
                                            }
                                        }
                                        return q6.c;
                                    }
                                });
                            }
                        }
                    }
                } else {
                    mainActivity2.G();
                }
                return q6.c;
        }
    }

    public /* synthetic */ i2(p4 p4Var, String str, MainActivity mainActivity, boolean z, TextView textView, TextView textView2, LinearLayout linearLayout, String str2, String str3, p4 p4Var2, EditText editText, LinkedHashSet linkedHashSet) {
        this.d = p4Var;
        this.e = str;
        this.b = mainActivity;
        this.i = z;
        this.f = textView;
        this.h = textView2;
        this.c = linearLayout;
        this.g = str2;
        this.l = str3;
        this.j = p4Var2;
        this.m = editText;
        this.k = linkedHashSet;
    }

    public /* synthetic */ i2(MainActivity mainActivity, boolean z, String str, String str2, ArrayList arrayList, p4 p4Var, String str3, TextView textView, String str4, TextView textView2, p4 p4Var2, LinkedHashSet linkedHashSet) {
        this.b = mainActivity;
        this.i = z;
        this.e = str;
        this.g = str2;
        this.c = arrayList;
        this.d = p4Var;
        this.l = str3;
        this.f = textView;
        this.m = str4;
        this.h = textView2;
        this.j = p4Var2;
        this.k = linkedHashSet;
    }
}
