package o;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.View;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class z3 extends View {
    public final /* synthetic */ int a;
    public final Paint b;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z3(MainActivity mainActivity, int i, int i2) {
        super(mainActivity);
        this.a = i2;
        switch (i2) {
            case 1:
                super(mainActivity);
                Paint paint = new Paint(1);
                paint.setColor(i);
                paint.setStyle(Paint.Style.STROKE);
                int iB = mainActivity.B(1);
                paint.setStrokeWidth(iB < 2 ? 2 : iB);
                paint.setStrokeCap(Paint.Cap.ROUND);
                this.b = paint;
                break;
            case 2:
                super(mainActivity);
                Paint paint2 = new Paint(1);
                paint2.setColor(i);
                paint2.setStyle(Paint.Style.STROKE);
                paint2.setStrokeWidth(mainActivity.B(2));
                paint2.setStrokeCap(Paint.Cap.ROUND);
                paint2.setStrokeJoin(Paint.Join.ROUND);
                this.b = paint2;
                break;
            default:
                Paint paint3 = new Paint(1);
                paint3.setColor(i);
                paint3.setStyle(Paint.Style.STROKE);
                paint3.setStrokeWidth(mainActivity.B(2));
                paint3.setStrokeCap(Paint.Cap.ROUND);
                paint3.setStrokeJoin(Paint.Join.ROUND);
                this.b = paint3;
                break;
        }
    }

    @Override // android.view.View
    public final void onDraw(Canvas canvas) {
        switch (this.a) {
            case 0:
                a1.g("canvas", canvas);
                super.onDraw(canvas);
                float width = getWidth();
                float height = getHeight();
                Path path = new Path();
                float f = 0.36f * height;
                path.moveTo(0.22f * width, f);
                path.lineTo(0.5f * width, height * 0.66f);
                path.lineTo(width * 0.78f, f);
                canvas.drawPath(path, this.b);
                break;
            case 1:
                a1.g("canvas", canvas);
                super.onDraw(canvas);
                float width2 = getWidth();
                float height2 = getHeight();
                float f2 = width2 / 2.0f;
                float f3 = height2 / 2.0f;
                float fMin = (Math.min(width2, height2) / 2.0f) - (0.1f * width2);
                if (fMin > 0.0f) {
                    Paint paint = this.b;
                    canvas.drawCircle(f2, f3, fMin, paint);
                    float f4 = 0.46f * fMin;
                    canvas.drawOval(f2 - f4, f3 - fMin, f2 + f4, f3 + fMin, paint);
                    canvas.drawLine(f2 - fMin, f3, f2 + fMin, f3, paint);
                    float f5 = 0.5f * fMin;
                    float f6 = (fMin * fMin) - (f5 * f5);
                    float fSqrt = (float) Math.sqrt(f6 >= 0.0f ? f6 : 0.0f);
                    float f7 = f2 - fSqrt;
                    float f8 = f3 - f5;
                    float f9 = fSqrt + f2;
                    canvas.drawLine(f7, f8, f9, f8, paint);
                    float f10 = f3 + f5;
                    canvas.drawLine(f7, f10, f9, f10, paint);
                    break;
                }
                break;
            case 2:
                a1.g("canvas", canvas);
                super.onDraw(canvas);
                float width3 = getWidth();
                float height3 = getHeight();
                Path path2 = new Path();
                float f11 = 0.38f * width3;
                path2.moveTo(f11, 0.26f * height3);
                path2.lineTo(width3 * 0.64f, 0.5f * height3);
                path2.lineTo(f11, height3 * 0.74f);
                canvas.drawPath(path2, this.b);
                break;
            default:
                a1.g("canvas", canvas);
                super.onDraw(canvas);
                float width4 = getWidth();
                float height4 = getHeight();
                float f12 = 0.5f * height4;
                Paint paint2 = this.b;
                canvas.drawLine(width4 * 0.76f, f12, width4 * 0.26f, f12, paint2);
                Path path3 = new Path();
                float f13 = 0.48f * width4;
                path3.moveTo(f13, 0.27f * height4);
                path3.lineTo(width4 * 0.24f, f12);
                path3.lineTo(f13, height4 * 0.73f);
                canvas.drawPath(path3, paint2);
                break;
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z3(MainActivity mainActivity) {
        super(mainActivity);
        this.a = 3;
        Paint paint = new Paint(1);
        paint.setColor(mainActivity.c);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(mainActivity.B(2));
        paint.setStrokeCap(Paint.Cap.ROUND);
        paint.setStrokeJoin(Paint.Join.ROUND);
        this.b = paint;
    }
}
