package o;

import android.view.View;
import kotlin.jvm.functions.Function0;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class h1 implements View.OnClickListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ Function0 b;

    public /* synthetic */ h1(Function0 function0, int i) {
        this.a = i;
        this.b = function0;
    }

    @Override // android.view.View.OnClickListener
    public final void onClick(View view) {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                this.b.invoke();
                break;
            case 1:
                boolean z2 = MainActivity.z0;
                this.b.invoke();
                break;
            case 2:
                boolean z3 = MainActivity.z0;
                this.b.invoke();
                break;
            case 3:
                boolean z4 = MainActivity.z0;
                this.b.invoke();
                break;
            case 4:
                boolean z5 = MainActivity.z0;
                this.b.invoke();
                break;
            case 5:
                boolean z6 = MainActivity.z0;
                this.b.invoke();
                break;
            default:
                boolean z7 = MainActivity.z0;
                this.b.invoke();
                break;
        }
    }
}
