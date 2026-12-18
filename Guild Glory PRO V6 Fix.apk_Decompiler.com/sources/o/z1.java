package o;

import android.app.AlertDialog;
import android.graphics.Color;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.text.InputFilter;
import android.view.View;
import android.widget.Button;
import android.widget.EditText;
import android.widget.LinearLayout;
import kotlin.jvm.functions.Function0;
import org.json.JSONException;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;
import studio.guild.preview.SecureRuntime;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class z1 implements Function0 {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;
    public final /* synthetic */ MainActivity c;

    public /* synthetic */ z1(p4 p4Var, MainActivity mainActivity, int i) {
        this.a = i;
        this.b = p4Var;
        this.c = mainActivity;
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
    public final Object invoke() {
        int i;
        int i2 = 1;
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                Object obj = ((p4) this.b).a;
                if (obj == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj).dismiss();
                MainActivity mainActivity = this.c;
                mainActivity.m0(SecureRuntime.howToGetKeyUrl(mainActivity));
                return q6.c;
            case 1:
                boolean z2 = MainActivity.z0;
                Object obj2 = ((p4) this.b).a;
                if (obj2 == null) {
                    a1.m("dialog");
                    throw null;
                }
                ((AlertDialog) obj2).dismiss();
                MainActivity mainActivity2 = this.c;
                mainActivity2.m0(SecureRuntime.howToUseAppUrl(mainActivity2));
                return q6.c;
            default:
                boolean z3 = MainActivity.z0;
                final MainActivity mainActivity3 = this.c;
                if (!mainActivity3.isFinishing() && !mainActivity3.isDestroyed()) {
                    JSONObject jSONObject = (JSONObject) this.b;
                    final String strOptString = jSONObject.optString("guild_id");
                    CharSequence charSequenceOptString = jSONObject.optString("name");
                    String strOptString2 = jSONObject.optString("region", "IND");
                    LinearLayout linearLayoutW = mainActivity3.w();
                    linearLayoutW.setBackground(mainActivity3.M(-8099670, 22));
                    mainActivity3.o0(linearLayoutW, 20);
                    linearLayoutW.setElevation(mainActivity3.B(10));
                    a aVar = a.a;
                    mainActivity3.a0(linearLayoutW, a.f("guild_edit_kicker", "EDIT GUILD"), 12, mainActivity3.c, true);
                    mainActivity3.a0(linearLayoutW, a.f("guild_edit_title", "Rename guild"), 22, mainActivity3.d, true);
                    mainActivity3.a0(linearLayoutW, a.g("guild_uid_srv", strOptString, strOptString2), 13, mainActivity3.e, false);
                    mainActivity3.F(linearLayoutW, 8);
                    final EditText editTextD = mainActivity3.D(linearLayoutW, a.f("guild_name_hint", "Guild Name (letters/numbers)"), 1);
                    editTextD.setFilters(new InputFilter[]{new v2(i2)});
                    editTextD.setText(charSequenceOptString);
                    mainActivity3.F(linearLayoutW, 10);
                    final p4 p4Var = new p4();
                    final Button button = new Button(mainActivity3);
                    m0.c("guild_save_name", "Save Name", button, false, 15.0f);
                    int i3 = mainActivity3.a;
                    button.setTextColor(i3);
                    Typeface typeface = Typeface.DEFAULT_BOLD;
                    button.setTypeface(typeface);
                    button.setBackground(mainActivity3.N(12));
                    button.setOnClickListener(new View.OnClickListener() { // from class: o.k3
                        @Override // android.view.View.OnClickListener
                        public final void onClick(View view) throws JSONException {
                            boolean z4 = MainActivity.z0;
                            MainActivity mainActivity4 = mainActivity3;
                            mainActivity4.getClass();
                            boolean zL1 = MainActivity.l1();
                            p4 p4Var2 = p4Var;
                            if (!zL1) {
                                Object obj3 = p4Var2.a;
                                if (obj3 == null) {
                                    a1.m("dialog");
                                    throw null;
                                }
                                MainActivity.A((AlertDialog) obj3);
                                mainActivity4.G();
                                return;
                            }
                            EditText editText = editTextD;
                            String string = e6.F(editText.getText().toString()).toString();
                            if (e6.z(string)) {
                                a aVar2 = a.a;
                                editText.setError(a.f("guild_err_name", "Enter a guild name"));
                                return;
                            }
                            Button button2 = button;
                            button2.setEnabled(false);
                            button2.setAlpha(0.6f);
                            JSONObject jSONObjectPut = new JSONObject().put("old_guild_id", strOptString).put("name", string);
                            a1.f("put(...)", jSONObjectPut);
                            mainActivity4.q("edit_guild", jSONObjectPut, new f3(button2, mainActivity4, p4Var2, 1));
                        }
                    });
                    linearLayoutW.addView(button, new LinearLayout.LayoutParams(-1, mainActivity3.B(46)));
                    if (jSONObject.optBoolean("invalid", false)) {
                        Button button2 = new Button(mainActivity3);
                        m0.c("guild_change_id_btn", "Change Guild ID", button2, false, 14.0f);
                        button2.setTextColor(Color.rgb(56, 217, 255));
                        button2.setTypeface(typeface);
                        button2.setBackground(mainActivity3.I0(Color.rgb(56, 217, 255), 12));
                        button2.setOnClickListener(new l3(mainActivity3, p4Var, jSONObject, 0));
                        LinearLayout.LayoutParams layoutParams = new LinearLayout.LayoutParams(-1, mainActivity3.B(44));
                        i = 8;
                        layoutParams.topMargin = mainActivity3.B(8);
                        linearLayoutW.addView(button2, layoutParams);
                    } else {
                        i = 8;
                    }
                    mainActivity3.F(linearLayoutW, i);
                    Button button3 = new Button(mainActivity3);
                    m0.c("btn_cancel", "Cancel", button3, false, 14.0f);
                    button3.setTextColor(mainActivity3.e);
                    GradientDrawable gradientDrawableP = mainActivity3.p(i3, 12);
                    gradientDrawableP.setStroke(mainActivity3.B(1), -11451810);
                    button3.setBackground(gradientDrawableP);
                    button3.setOnClickListener(new m1(p4Var, 7));
                    linearLayoutW.addView(button3, new LinearLayout.LayoutParams(-1, mainActivity3.B(42)));
                    p4Var.a = mainActivity3.Y0(linearLayoutW, true);
                }
                return q6.c;
        }
    }

    public /* synthetic */ z1(MainActivity mainActivity, JSONObject jSONObject) {
        this.a = 2;
        this.c = mainActivity;
        this.b = jSONObject;
    }
}
