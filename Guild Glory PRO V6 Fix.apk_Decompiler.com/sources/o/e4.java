package o;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.view.View;
import studio.guild.preview.MainActivity;

/* JADX INFO: loaded from: classes.dex */
public final class e4 extends View {
    public final /* synthetic */ int a;
    public final Paint b;
    public final /* synthetic */ MainActivity c;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public e4(MainActivity mainActivity, int i) {
        super(mainActivity);
        this.a = i;
        this.c = mainActivity;
        switch (i) {
            case 1:
                super(mainActivity);
                Paint paint = new Paint(1);
                paint.setColor(mainActivity.c);
                paint.setStyle(Paint.Style.STROKE);
                paint.setStrokeWidth(mainActivity.B(2));
                this.b = paint;
                break;
            case 2:
                super(mainActivity);
                Paint paint2 = new Paint(1);
                paint2.setColor(mainActivity.a);
                paint2.setStyle(Paint.Style.STROKE);
                paint2.setStrokeWidth(mainActivity.B(2));
                paint2.setStrokeCap(Paint.Cap.ROUND);
                this.b = paint2;
                break;
            case 3:
                super(mainActivity);
                Paint paint3 = new Paint(1);
                paint3.setColor(mainActivity.c);
                paint3.setStyle(Paint.Style.FILL);
                this.b = paint3;
                break;
            default:
                Paint paint4 = new Paint(1);
                paint4.setColor(-1);
                paint4.setStyle(Paint.Style.STROKE);
                paint4.setStrokeWidth(mainActivity.B(2));
                paint4.setStrokeCap(Paint.Cap.ROUND);
                this.b = paint4;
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
                MainActivity mainActivity = this.c;
                float fB = mainActivity.B(3);
                float fB2 = mainActivity.B(3);
                Paint paint = this.b;
                canvas.drawRoundRect(width * 0.14f, height * 0.25f, width * 0.72f, height * 0.85f, fB, fB2, paint);
                float f = width * 0.85f;
                float f2 = height * 0.15f;
                canvas.drawLine(width * 0.45f, height * 0.55f, f, f2, paint);
                canvas.drawLine(width * 0.58f, f2, f, f2, paint);
                canvas.drawLine(f, f2, f, height * 0.42f, paint);
                break;
            case 1:
                a1.g("canvas", canvas);
                super.onDraw(canvas);
                float width2 = getWidth();
                float height2 = getHeight();
                MainActivity mainActivity2 = this.c;
                float fB3 = mainActivity2.B(3);
                float fB4 = mainActivity2.B(3);
                Paint paint2 = this.b;
                canvas.drawRoundRect(width2 * 0.3f, height2 * 0.14f, width2 * 0.84f, height2 * 0.7f, fB3, fB4, paint2);
                canvas.drawRoundRect(width2 * 0.14f, height2 * 0.3f, width2 * 0.68f, height2 * 0.86f, mainActivity2.B(3), mainActivity2.B(3), paint2);
                break;
            case 2:
                a1.g("canvas", canvas);
                super.onDraw(canvas);
                float width3 = getWidth();
                float height3 = getHeight();
                MainActivity mainActivity3 = this.c;
                float fB5 = mainActivity3.B(3);
                float fB6 = mainActivity3.B(3);
                Paint paint3 = this.b;
                canvas.drawRoundRect(width3 * 0.15f, height3 * 0.25f, width3 * 0.72f, height3 * 0.85f, fB5, fB6, paint3);
                float f3 = width3 * 0.85f;
                float f4 = height3 * 0.15f;
                canvas.drawLine(width3 * 0.45f, height3 * 0.55f, f3, f4, paint3);
                canvas.drawLine(width3 * 0.58f, f4, f3, f4, paint3);
                canvas.drawLine(f3, f4, f3, height3 * 0.42f, paint3);
                break;
            default:
                a1.g("canvas", canvas);
                super.onDraw(canvas);
                float width4 = getWidth();
                float height4 = getHeight();
                canvas.save();
                canvas.translate(width4 * 0.5f, 0.5f * height4);
                canvas.rotate(35.0f);
                Path path = new Path();
                float f5 = -height4;
                float f6 = 0.3f * f5;
                path.moveTo(0.0f, f6);
                float f7 = 0.08f * f5;
                float f8 = width4 * 0.13f;
                float f9 = height4 * 0.16f;
                path.quadTo(width4 * 0.16f, f7, f8, f9);
                float f10 = -width4;
                float f11 = 0.13f * f10;
                path.lineTo(f11, f9);
                path.quadTo(0.16f * f10, f7, 0.0f, f6);
                path.close();
                Paint paint4 = this.b;
                canvas.drawPath(path, paint4);
                Path path2 = new Path();
                float f12 = 0.05f * height4;
                path2.moveTo(f11, f12);
                float f13 = height4 * 0.22f;
                path2.lineTo(f10 * 0.25f, f13);
                path2.lineTo(f10 * 0.11f, f9);
                path2.close();
                Path path3 = new Path();
                path3.moveTo(f8, f12);
                path3.lineTo(0.25f * width4, f13);
                path3.lineTo(0.11f * width4, f9);
                path3.close();
                canvas.drawPath(path2, paint4);
                canvas.drawPath(path3, paint4);
                paint4.setColor(-13884358);
                canvas.drawCircle(0.0f, f5 * 0.04f, width4 * 0.055f, paint4);
                paint4.setColor(this.c.c);
                canvas.restore();
                break;
        }
    }
}
