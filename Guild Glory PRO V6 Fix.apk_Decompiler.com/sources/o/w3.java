package o;

import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;
import android.graphics.drawable.Drawable;

/* JADX INFO: loaded from: classes.dex */
public final class w3 extends Drawable {
    public final float a;
    public final float b;
    public float c;
    public final int[] d = {-16714241, -8704001, -53613, -10752, -16711773, -16714241};
    public final Paint e = new Paint(1);
    public final Paint f;
    public final Paint g;
    public final RectF h;
    public final Matrix i;
    public SweepGradient j;
    public int k;
    public int l;

    public w3(float f, float f2) {
        this.a = f;
        this.b = f2;
        Paint paint = new Paint(1);
        Paint.Style style = Paint.Style.STROKE;
        paint.setStyle(style);
        paint.setStrokeWidth(2.1f * f2);
        paint.setAlpha(95);
        this.f = paint;
        Paint paint2 = new Paint(1);
        paint2.setStyle(style);
        paint2.setStrokeWidth(f2);
        this.g = paint2;
        this.h = new RectF();
        this.i = new Matrix();
        this.k = -1;
        this.l = -1;
    }

    @Override // android.graphics.drawable.Drawable
    public final void draw(Canvas canvas) {
        a1.g("canvas", canvas);
        Rect bounds = getBounds();
        a1.f("getBounds(...)", bounds);
        int iWidth = bounds.width();
        int iHeight = bounds.height();
        if (iWidth <= 0 || iHeight <= 0) {
            return;
        }
        Paint paint = this.f;
        Paint paint2 = this.g;
        Paint paint3 = this.e;
        if (iWidth > 0 && iHeight > 0 && (iWidth != this.k || iHeight != this.l)) {
            this.k = iWidth;
            this.l = iHeight;
            float f = iWidth;
            float f2 = iHeight;
            paint3.setShader(new LinearGradient(0.0f, 0.0f, f, f2, new int[]{-16047559, -14610118, -15979732}, (float[]) null, Shader.TileMode.CLAMP));
            SweepGradient sweepGradient = new SweepGradient(f / 2.0f, f2 / 2.0f, this.d, (float[]) null);
            this.j = sweepGradient;
            paint2.setShader(sweepGradient);
            paint.setShader(this.j);
        }
        float f3 = this.b * 1.15f;
        RectF rectF = this.h;
        rectF.set(bounds.left + f3, bounds.top + f3, bounds.right - f3, bounds.bottom - f3);
        float f4 = this.a - f3;
        if (f4 < 4.0f) {
            f4 = 4.0f;
        }
        SweepGradient sweepGradient2 = this.j;
        if (sweepGradient2 != null) {
            Matrix matrix = this.i;
            matrix.setRotate(this.c, bounds.exactCenterX(), bounds.exactCenterY());
            sweepGradient2.setLocalMatrix(matrix);
        }
        canvas.drawRoundRect(rectF, f4, f4, paint);
        canvas.drawRoundRect(rectF, f4, f4, paint3);
        canvas.drawRoundRect(rectF, f4, f4, paint2);
    }

    @Override // android.graphics.drawable.Drawable
    public final int getOpacity() {
        return -3;
    }

    @Override // android.graphics.drawable.Drawable
    public final void setAlpha(int i) {
        this.e.setAlpha(i);
        this.g.setAlpha(i);
        this.f.setAlpha((i * 95) / 255);
    }

    @Override // android.graphics.drawable.Drawable
    public final void setColorFilter(ColorFilter colorFilter) {
        this.e.setColorFilter(colorFilter);
        this.g.setColorFilter(colorFilter);
        this.f.setColorFilter(colorFilter);
    }
}
