package o;

import android.text.Editable;
import android.text.TextWatcher;
import android.widget.LinearLayout;
import kotlin.jvm.functions.Function1;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class f4 implements TextWatcher {
    public final /* synthetic */ LinearLayout a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ String c;
    public final /* synthetic */ String d;
    public final /* synthetic */ String e;
    public final /* synthetic */ p4 f;
    public final /* synthetic */ Function1 g;

    public f4(LinearLayout linearLayout, MainActivity mainActivity, String str, String str2, String str3, p4 p4Var, Function1 function1) {
        this.a = linearLayout;
        this.b = mainActivity;
        this.c = str;
        this.d = str2;
        this.e = str3;
        this.f = p4Var;
        this.g = function1;
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        String string;
        if (charSequence == null || (string = charSequence.toString()) == null) {
            string = "";
        }
        MainActivity.W0(this.a, this.b, this.c, this.d, this.e, this.f, this.g, string);
    }
}
