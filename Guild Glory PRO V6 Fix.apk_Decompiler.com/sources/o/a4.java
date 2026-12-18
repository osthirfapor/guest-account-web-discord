package o;

import android.widget.TextView;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class a4 implements Runnable {
    public final /* synthetic */ m4 a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ TextView c;

    public a4(m4 m4Var, MainActivity mainActivity, TextView textView) {
        this.a = m4Var;
        this.b = mainActivity;
        this.c = textView;
    }

    @Override // java.lang.Runnable
    public final void run() {
        CharSequence charSequenceF;
        if (!this.a.a || this.b.isFinishing() || this.b.isDestroyed()) {
            return;
        }
        TextView textView = this.c;
        n0 n0Var = n0.a;
        int i = n0.j;
        if (i == 0) {
            throw null;
        }
        int i2 = i - 1;
        if (i2 == 1) {
            a aVar = a.a;
            charSequenceF = a.f("mod_phase_prep", "Preparing runtime & verifying device...");
        } else if (i2 == 2) {
            a aVar2 = a.a;
            charSequenceF = a.f("mod_phase_dl", "Downloading encrypted RAM engine from VPS...");
        } else if (i2 == 3) {
            a aVar3 = a.a;
            charSequenceF = a.f("mod_phase_init", "Starting Python & extracting modules (first boot takes ~30-60s)...");
        } else if (i2 != 4) {
            charSequenceF = this.c.getText();
        } else {
            a aVar4 = a.a;
            charSequenceF = a.f("mod_phase_deps", "Verifying device Python dependencies...");
        }
        textView.setText(charSequenceF);
        this.b.g.postDelayed(this, 450L);
    }
}
