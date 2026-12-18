package o;

import android.view.View;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class v1 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ int c;

    public /* synthetic */ v1(MainActivity mainActivity, int i, int i2) {
        this.a = i2;
        this.b = mainActivity;
        this.c = i;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                this.b.b1(this.c);
                break;
            case 1:
                boolean z2 = MainActivity.z0;
                this.b.b1(this.c);
                break;
            case 2:
                boolean z3 = MainActivity.z0;
                this.b.b1(this.c);
                break;
            default:
                boolean z4 = MainActivity.z0;
                MainActivity mainActivity = this.b;
                mainActivity.getClass();
                mainActivity.q1(new r2(mainActivity, this.c, 1));
                break;
        }
    }
}
