package o;

import android.app.AlertDialog;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.InputFilter;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import java.util.Locale;
import java.util.regex.Pattern;
import kotlin.jvm.functions.Function0;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class k1 implements Function0 {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ String c;

    public /* synthetic */ k1(MainActivity mainActivity, String str, int i) {
        this.a = i;
        this.b = mainActivity;
        this.c = str;
    }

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
    @Override // kotlin.jvm.functions.Function0
    public final Object invoke() throws JSONException {
        int i = 1;
        int i2 = 0;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                final MainActivity mainActivity = this.b;
                if (!mainActivity.isFinishing() && !mainActivity.isDestroyed()) {
                    LinearLayout linearLayoutW = mainActivity.w();
                    linearLayoutW.setBackground(mainActivity.M(-8099670, 22));
                    mainActivity.o0(linearLayoutW, 20);
                    linearLayoutW.setElevation(mainActivity.B(10));
                    a aVar = a.a;
                    mainActivity.a0(linearLayoutW, a.f("guild_new_kicker", "NEW GUILD"), 12, mainActivity.c, true);
                    mainActivity.a0(linearLayoutW, a.f("guild_new_title", "Create a guild"), 22, mainActivity.d, true);
                    mainActivity.F(linearLayoutW, 8);
                    final EditText editTextD = mainActivity.D(linearLayoutW, a.f("guild_name_hint", "Guild Name (letters/numbers)"), 1);
                    editTextD.setFilters(new InputFilter[]{new v2(i)});
                    final EditText editTextF0 = mainActivity.f0(linearLayoutW, a.f("guild_uid_hint", "Guild UID (numbers only)"));
                    mainActivity.a0(linearLayoutW, a.f("guild_select_srv", "Select Server"), 13, mainActivity.e, true);
                    final p4 p4Var = new p4();
                    String upperCase = e6.F(this.c).toString().toUpperCase(Locale.ROOT);
                    a1.f("toUpperCase(...)", upperCase);
                    if (e6.z(upperCase)) {
                        upperCase = "IND";
                    }
                    p4Var.a = upperCase;
                    LinearLayout linearLayoutB = m0.b(mainActivity, 0, 16);
                    int i3 = mainActivity.a;
                    GradientDrawable gradientDrawableP = mainActivity.p(i3, 12);
                    gradientDrawableP.setStroke(mainActivity.B(1), -10135693);
                    linearLayoutB.setBackground(gradientDrawableP);
                    linearLayoutB.setPadding(mainActivity.B(14), mainActivity.B(11), mainActivity.B(14), mainActivity.B(11));
                    TextView textViewY = mainActivity.Y(mainActivity.K0((String) p4Var.a), 15, mainActivity.d, true);
                    TextView textViewY2 = mainActivity.Y((String) p4Var.a, 11, i3, true);
                    textViewY2.setBackground(mainActivity.p(mainActivity.J0((String) p4Var.a), 8));
                    textViewY2.setPadding(mainActivity.B(9), mainActivity.B(4), mainActivity.B(9), mainActivity.B(4));
                    LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(0, -2, 1.0f);
                    layoutParams.setMarginEnd(mainActivity.B(8));
                    linearLayoutB.addView(textViewY, layoutParams);
                    LinearLayout.LayoutParams layoutParams2 = new LinearLayout.LayoutParams(-2, -2);
                    layoutParams2.setMarginEnd(mainActivity.B(8));
                    linearLayoutB.addView(textViewY2, layoutParams2);
                    linearLayoutB.addView(new z3(mainActivity, mainActivity.c, 0), new LinearLayout.LayoutParams(mainActivity.B(15), mainActivity.B(15)));
                    linearLayoutB.setOnClickListener(new a2(mainActivity, p4Var, textViewY, textViewY2));
                    linearLayoutW.addView(linearLayoutB, new LinearLayout.LayoutParams(-1, -2));
                    mainActivity.F(linearLayoutW, 14);
                    final p4 p4Var2 = new p4();
                    final Button button = new Button(mainActivity);
                    m0.c("guild_create_btn", "Create Guild", button, false, 15.0f);
                    button.setTextColor(i3);
                    button.setTypeface(Typeface.DEFAULT_BOLD);
                    button.setBackground(mainActivity.N(12));
                    button.setOnClickListener(new View.OnClickListener() { // from class: o.b2
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) throws JSONException {
                            boolean z2 = MainActivity.z0;
                            MainActivity mainActivity2 = mainActivity;
                            mainActivity2.getClass();
                            boolean zL1 = MainActivity.l1();
                            p4 p4Var3 = p4Var2;
                            if (!zL1) {
                                Object obj = p4Var3.a;
                                if (obj == null) {
                                    a1.m("dialog");
                                    throw null;
                                }
                                MainActivity.A((AlertDialog) obj);
                                mainActivity2.G();
                                return;
                            }
                            EditText editText = editTextD;
                            String string = e6.F(editText.getText().toString()).toString();
                            EditText editText2 = editTextF0;
                            String string2 = e6.F(editText2.getText().toString()).toString();
                            if (e6.z(string)) {
                                a aVar2 = a.a;
                                editText.setError(a.f("guild_err_name", "Enter a guild name"));
                                return;
                            }
                            Pattern patternCompile = Pattern.compile("[0-9]+");
                            a1.f("compile(...)", patternCompile);
                            a1.g("input", string2);
                            if (!patternCompile.matcher(string2).matches()) {
                                a aVar3 = a.a;
                                editText2.setError(a.f("guild_err_uid", "Enter a numeric Guild UID"));
                                return;
                            }
                            Button button2 = button;
                            button2.setEnabled(false);
                            button2.setAlpha(0.6f);
                            MainActivity.A0(mainActivity2);
                            JSONObject jSONObjectPut = new JSONObject().put("name", string).put("guild_id", string2).put("region", p4Var.a);
                            a1.f("put(...)", jSONObjectPut);
                            mainActivity2.q("create_guild", jSONObjectPut, new f3(button2, mainActivity2, p4Var3, 0));
                        }
                    });
                    linearLayoutW.addView(button, new LinearLayout.LayoutParams(-1, mainActivity.B(46)));
                    mainActivity.F(linearLayoutW, 8);
                    Button button2 = new Button(mainActivity);
                    m0.c("btn_cancel", "Cancel", button2, false, 14.0f);
                    button2.setTextColor(mainActivity.e);
                    GradientDrawable gradientDrawableP2 = mainActivity.p(i3, 12);
                    gradientDrawableP2.setStroke(mainActivity.B(1), -11451810);
                    button2.setBackground(gradientDrawableP2);
                    button2.setOnClickListener(new m1(p4Var2, 2));
                    linearLayoutW.addView(button2, new LinearLayout.LayoutParams(-1, mainActivity.B(42)));
                    p4Var2.a = mainActivity.Y0(linearLayoutW, true);
                }
                break;
            case 1:
                String str = this.c;
                MainActivity mainActivity2 = this.b;
                mainActivity2.k = str;
                mainActivity2.B0();
                n0 n0Var = n0.a;
                if (n0.d()) {
                    JSONObject jSONObjectPut = new JSONObject().put("action", "tab_switch");
                    a1.f("put(...)", jSONObjectPut);
                    mainActivity2.q("verify_action_access", jSONObjectPut, new t1(mainActivity2, 7));
                }
                break;
            case 2:
                boolean z2 = MainActivity.z0;
                this.b.t0(this.c);
                break;
            case 3:
                boolean z3 = MainActivity.z0;
                String str2 = this.c;
                MainActivity mainActivity3 = this.b;
                mainActivity3.getClass();
                mainActivity3.q1(new k1(mainActivity3, str2, i2));
                break;
            default:
                boolean z4 = MainActivity.z0;
                String str3 = this.c;
                a1.d(str3);
                this.b.t0(str3);
                break;
        }
        return q6.c;
    }
}
