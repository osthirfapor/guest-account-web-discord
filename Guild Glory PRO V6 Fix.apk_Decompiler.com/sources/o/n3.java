package o;

import android.animation.ValueAnimator;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.TextView;
import kotlin.jvm.functions.Function0;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class n3 implements Runnable {
    public final /* synthetic */ int a = 1;
    public final /* synthetic */ MainActivity b;
    public final /* synthetic */ Object c;
    public final /* synthetic */ Object d;
    public final /* synthetic */ Object e;
    public final /* synthetic */ Object f;

    public /* synthetic */ n3(TextView textView, FrameLayout frameLayout, TextView textView2, MainActivity mainActivity, View view) {
        this.c = textView;
        this.d = frameLayout;
        this.e = textView2;
        this.b = mainActivity;
        this.f = view;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                boolean z2 = ((m4) this.c).a;
                this.b.d1((String) ((p4) this.d).a, (String) ((p4) this.e).a, z2);
                Function0 function0 = (Function0) this.f;
                if (function0 != null) {
                    function0.invoke();
                }
                break;
            default:
                boolean z3 = MainActivity.z0;
                ((TextView) this.c).animate().alpha(1.0f).translationY(0.0f).setDuration(420L).start();
                ((FrameLayout) this.d).animate().alpha(1.0f).setDuration(300L).start();
                ((TextView) this.e).animate().alpha(1.0f).setDuration(300L).start();
                ValueAnimator valueAnimatorOfInt = ValueAnimator.ofInt(0, this.b.B(200));
                valueAnimatorOfInt.setDuration(950L);
                valueAnimatorOfInt.addUpdateListener(new i1(0, (View) this.f));
                valueAnimatorOfInt.start();
                break;
        }
    }

    public /* synthetic */ n3(MainActivity mainActivity, m4 m4Var, p4 p4Var, p4 p4Var2, Function0 function0) {
        this.b = mainActivity;
        this.c = m4Var;
        this.d = p4Var;
        this.e = p4Var2;
        this.f = function0;
    }
}
