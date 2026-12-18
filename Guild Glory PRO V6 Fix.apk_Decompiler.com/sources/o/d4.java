package o;

import android.text.Editable;
import android.text.TextWatcher;
import android.widget.TextView;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class d4 implements TextWatcher {
    public final /* synthetic */ ArrayList a;
    public final /* synthetic */ p4 b;
    public final /* synthetic */ String c;
    public final /* synthetic */ TextView d;
    public final /* synthetic */ String e;
    public final /* synthetic */ TextView f;
    public final /* synthetic */ MainActivity g;
    public final /* synthetic */ boolean h;
    public final /* synthetic */ p4 i;
    public final /* synthetic */ LinkedHashSet j;

    public d4(ArrayList arrayList, p4 p4Var, String str, TextView textView, String str2, TextView textView2, MainActivity mainActivity, boolean z, p4 p4Var2, LinkedHashSet linkedHashSet) {
        this.a = arrayList;
        this.b = p4Var;
        this.c = str;
        this.d = textView;
        this.e = str2;
        this.f = textView2;
        this.g = mainActivity;
        this.h = z;
        this.i = p4Var2;
        this.j = linkedHashSet;
    }

    @Override // android.text.TextWatcher
    public final void afterTextChanged(Editable editable) {
    }

    @Override // android.text.TextWatcher
    public final void beforeTextChanged(CharSequence charSequence, int i, int i2, int i3) {
    }

    @Override // android.text.TextWatcher
    public final void onTextChanged(CharSequence charSequence, int i, int i2, int i3) {
        MainActivity.j0(this.a, this.b, this.c, this.d, this.e, this.f, this.g, this.h, this.i, this.j);
    }
}
