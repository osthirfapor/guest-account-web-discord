package o;

import android.view.MotionEvent;
import android.view.View;
import android.view.animation.OvershootInterpolator;
import studio.guild.preview.FloatingOverlayService;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class s0 implements View.OnTouchListener {
    public final /* synthetic */ int a;

    public /* synthetic */ s0(int i) {
        this.a = i;
    }

    @Override // android.view.View.OnTouchListener
    public final boolean onTouch(View view, MotionEvent motionEvent) {
        switch (this.a) {
            case 0:
                boolean z = FloatingOverlayService.x;
                int actionMasked = motionEvent.getActionMasked();
                if (actionMasked == 0) {
                    view.animate().scaleX(0.94f).scaleY(0.94f).setDuration(75L).start();
                } else if (actionMasked == 1 || actionMasked == 3) {
                    view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(110L).start();
                }
                break;
            default:
                boolean z2 = MainActivity.z0;
                int actionMasked2 = motionEvent.getActionMasked();
                if (actionMasked2 == 0) {
                    view.animate().scaleX(0.97f).scaleY(0.97f).setDuration(95L).start();
                } else if (actionMasked2 == 1 || actionMasked2 == 3) {
                    view.animate().scaleX(1.0f).scaleY(1.0f).setDuration(140L).setInterpolator(new OvershootInterpolator(1.2f)).start();
                }
                break;
        }
        return false;
    }
}
