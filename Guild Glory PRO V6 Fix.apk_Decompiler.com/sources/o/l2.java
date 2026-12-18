package o;

import android.view.View;
import org.json.JSONObject;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class l2 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ JSONObject c;

    public /* synthetic */ l2(int i, JSONObject jSONObject, MainActivity mainActivity) {
        this.a = i;
        this.b = mainActivity;
        this.c = jSONObject;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                this.b.s(this.c);
                break;
            case 1:
                boolean z2 = MainActivity.z0;
                this.b.s(this.c);
                break;
            default:
                boolean z3 = MainActivity.z0;
                this.b.s(this.c);
                break;
        }
    }
}
