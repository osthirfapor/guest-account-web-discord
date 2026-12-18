package o;

import android.animation.ValueAnimator;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.view.View;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class y3 extends View {
    public float a;
    public ValueAnimator b;
    public final Paint c;
    public final Path d;
    public final RectF e;
    public final /* synthetic */ MainActivity f;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public y3(MainActivity mainActivity) {
        super(mainActivity);
        this.f = mainActivity;
        this.a = -0.35f;
        this.c = new Paint(1);
        this.d = new Path();
        this.e = new RectF();
    }

    @Override // android.view.View
    public final void onAttachedToWindow() {
        super.onAttachedToWindow();
        ValueAnimator valueAnimatorOfFloat = ValueAnimator.ofFloat(-0.35f, 1.35f);
        valueAnimatorOfFloat.setDuration(2800L);
        valueAnimatorOfFloat.setRepeatCount(-1);
        valueAnimatorOfFloat.setStartDelay(600L);
        valueAnimatorOfFloat.addUpdateListener(new i1(2, this));
        valueAnimatorOfFloat.start();
        this.b = valueAnimatorOfFloat;
    }

    @Override // android.view.View
    public final void onDetachedFromWindow() {
        ValueAnimator valueAnimator = this.b;
        if (valueAnimator != null) {
            valueAnimator.cancel();
        }
        this.b = null;
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        a1.g("canvas", canvas);
        super.onDraw(canvas);
        float width = getWidth();
        float height = getHeight();
        if (width <= 0.0f || height <= 0.0f) {
            return;
        }
        Path path = this.d;
        path.reset();
        RectF rectF = this.e;
        rectF.set(0.0f, 0.0f, width, height);
        float fB = this.f.B(20);
        path.addRoundRect(rectF, fB, fB, Path.Direction.CW);
        canvas.save();
        canvas.clipPath(path);
        float f = 0.24f * width;
        float f2 = this.a * width;
        Paint paint = this.c;
        paint.setShader(new LinearGradient(f2 - f, 0.0f, f2 + f, height * 0.6f, new int[]{16777215, 855638015, 16777215}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, 0.0f, width, height, paint);
        canvas.restore();
    }
}
