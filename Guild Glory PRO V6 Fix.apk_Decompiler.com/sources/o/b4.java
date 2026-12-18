package o;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.view.View;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class b4 extends View {
    public final Paint a;
    public final Paint b;
    public final RectF c;
    public final RectF d;

    public b4(MainActivity mainActivity, int i) {
        super(mainActivity);
        Paint paint = new Paint(1);
        paint.setColor(i);
        paint.setStyle(Paint.Style.STROKE);
        int iB = mainActivity.B(2);
        paint.setStrokeWidth(iB < 3 ? 3 : iB);
        paint.setStrokeCap(Paint.Cap.ROUND);
        this.a = paint;
        Paint paint2 = new Paint(1);
        paint2.setColor(i);
        paint2.setStyle(Paint.Style.FILL);
        this.b = paint2;
        this.c = new RectF();
        this.d = new RectF();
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
        float f = 0.68f * width;
        float f2 = (width - f) / 2.0f;
        float f3 = 0.44f * height;
        RectF rectF = this.c;
        rectF.set(f2, f3, f2 + f, 0.9f * height);
        float f4 = width * 0.14f;
        canvas.drawRoundRect(rectF, f4, f4, this.b);
        float f5 = f * 0.56f;
        float f6 = (width - f5) / 2.0f;
        RectF rectF2 = this.d;
        rectF2.set(f6, 0.12f * height, f5 + f6, (height * 0.14f) + f3);
        canvas.drawArc(rectF2, 180.0f, 180.0f, false, this.a);
    }
}
