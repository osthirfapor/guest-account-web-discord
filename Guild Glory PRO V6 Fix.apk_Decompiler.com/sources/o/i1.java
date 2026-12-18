package o;

import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewGroup;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i1 implements ValueAnimator.AnimatorUpdateListener {
    public final /* synthetic */ int a;
    public final /* synthetic */ Object b;

    public /* synthetic */ i1(int i, Object obj) {
        this.a = i;
        this.b = obj;
    }

    @Override // android.animation.ValueAnimator.AnimatorUpdateListener
    public final void onAnimationUpdate(ValueAnimator valueAnimator) {
        switch (this.a) {
            case 0:
                boolean z = MainActivity.z0;
                a1.g("anim", valueAnimator);
                View view = (View) this.b;
                ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
                Object animatedValue = valueAnimator.getAnimatedValue();
                a1.e("null cannot be cast to non-null type kotlin.Int", animatedValue);
                layoutParams.width = ((Integer) animatedValue).intValue();
                view.setLayoutParams(layoutParams);
                break;
            case 1:
                boolean z2 = MainActivity.z0;
                a1.g("va", valueAnimator);
                Object animatedValue2 = valueAnimator.getAnimatedValue();
                a1.e("null cannot be cast to non-null type kotlin.Float", animatedValue2);
                float fFloatValue = ((Float) animatedValue2).floatValue();
                w3 w3Var = (w3) this.b;
                w3Var.c = fFloatValue;
                w3Var.invalidateSelf();
                break;
            default:
                a1.g("a", valueAnimator);
                Object animatedValue3 = valueAnimator.getAnimatedValue();
                a1.e("null cannot be cast to non-null type kotlin.Float", animatedValue3);
                float fFloatValue2 = ((Float) animatedValue3).floatValue();
                y3 y3Var = (y3) this.b;
                y3Var.a = fFloatValue2;
                y3Var.invalidate();
                break;
        }
    }
}
