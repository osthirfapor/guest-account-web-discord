package o;

import android.animation.ValueAnimator;
import android.view.View;

/* JADX INFO: loaded from: classes.dex */
public final class x3 implements View.OnAttachStateChangeListener {
    public final /* synthetic */ ValueAnimator a;

    public x3(ValueAnimator valueAnimator) {
        this.a = valueAnimator;
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewAttachedToWindow(View view) {
        a1.g("view", view);
        ValueAnimator valueAnimator = this.a;
        if (!valueAnimator.isStarted()) {
            valueAnimator.start();
        } else if (valueAnimator.isPaused()) {
            valueAnimator.resume();
        }
    }

    @Override // android.view.View.OnAttachStateChangeListener
    public final void onViewDetachedFromWindow(View view) {
        a1.g("view", view);
        this.a.cancel();
    }
}
