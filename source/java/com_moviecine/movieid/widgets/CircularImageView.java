package com.moviecine.movieid.widgets;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.net.Uri;
import android.util.AttributeSet;
import android.util.Log;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ImageView;
import androidx.core.view.ViewCompat;
import com.moviecine.movieid.R$styleable;

/* JADX INFO: loaded from: classes2.dex */
public class CircularImageView extends ImageView {

    /* JADX INFO: renamed from: u, reason: collision with root package name */
    public static final String f35389u = CircularImageView.class.getSimpleName();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f35390b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f35391c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f35392d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35393e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35394f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35395g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f35396h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public float f35397i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f35398j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f35399k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f35400l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public BitmapShader f35401m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Bitmap f35402n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public Paint f35403o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public Paint f35404p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public Paint f35405q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public ColorFilter f35406r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public Context f35407s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public Bitmap f35408t;

    public CircularImageView(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public Bitmap a(Drawable drawable) {
        if (drawable == null) {
            return null;
        }
        if (drawable instanceof BitmapDrawable) {
            Log.i(f35389u, "Bitmap drawable!");
            return ((BitmapDrawable) drawable).getBitmap();
        }
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        if (intrinsicWidth > 0 && intrinsicHeight > 0) {
            try {
                Bitmap bitmapCreateBitmap = Bitmap.createBitmap(intrinsicWidth, intrinsicHeight, Bitmap.Config.ARGB_8888);
                Canvas canvas = new Canvas(bitmapCreateBitmap);
                drawable.setBounds(0, 0, canvas.getWidth(), canvas.getHeight());
                drawable.draw(canvas);
                return bitmapCreateBitmap;
            } catch (OutOfMemoryError unused) {
                Log.e(f35389u, "Encountered OutOfMemoryError while generating bitmap!");
            }
        }
        return null;
    }

    public void setIconModeEnabled(boolean z10) {
    }

    public CircularImageView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f35408t = null;
        b(context, attributeSet, i10);
        this.f35407s = context;
    }

    public final void b(Context context, AttributeSet attributeSet, int i10) {
        Paint paint = new Paint();
        this.f35403o = paint;
        paint.setAntiAlias(true);
        Paint paint2 = new Paint();
        this.f35404p = paint2;
        paint2.setAntiAlias(true);
        this.f35404p.setStyle(Paint.Style.STROKE);
        Paint paint3 = new Paint();
        this.f35405q = paint3;
        paint3.setAntiAlias(true);
        setLayerType(1, null);
        TypedArray typedArrayObtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R$styleable.CircularImageView, i10, 0);
        this.f35390b = typedArrayObtainStyledAttributes.getBoolean(0, false);
        this.f35391c = typedArrayObtainStyledAttributes.getBoolean(3, false);
        this.f35396h = typedArrayObtainStyledAttributes.getBoolean(7, false);
        if (this.f35390b) {
            setBorderWidth(typedArrayObtainStyledAttributes.getDimensionPixelOffset(2, (int) ((context.getResources().getDisplayMetrics().density * 2.0f) + 0.5f)));
            setBorderColor(typedArrayObtainStyledAttributes.getColor(1, -1));
        }
        if (this.f35391c) {
            int i11 = (int) ((context.getResources().getDisplayMetrics().density * 2.0f) + 0.5f);
            setSelectorColor(typedArrayObtainStyledAttributes.getColor(4, 0));
            setSelectorStrokeWidth(typedArrayObtainStyledAttributes.getDimensionPixelOffset(6, i11));
            setSelectorStrokeColor(typedArrayObtainStyledAttributes.getColor(5, -16776961));
        }
        if (this.f35396h) {
            this.f35397i = typedArrayObtainStyledAttributes.getFloat(11, 4.0f);
            this.f35398j = typedArrayObtainStyledAttributes.getFloat(9, 0.0f);
            this.f35399k = typedArrayObtainStyledAttributes.getFloat(10, 2.0f);
            this.f35400l = typedArrayObtainStyledAttributes.getColor(8, ViewCompat.MEASURED_STATE_MASK);
            setShadowEnabled(true);
        }
        typedArrayObtainStyledAttributes.recycle();
    }

    public void e() {
        if (this.f35402n == null) {
            return;
        }
        Bitmap bitmap = this.f35402n;
        Shader.TileMode tileMode = Shader.TileMode.CLAMP;
        this.f35401m = new BitmapShader(bitmap, tileMode, tileMode);
        if (this.f35394f == this.f35402n.getWidth() && this.f35394f == this.f35402n.getHeight()) {
            return;
        }
        Matrix matrix = new Matrix();
        float width = this.f35394f / this.f35402n.getWidth();
        matrix.setScale(width, width);
        this.f35401m.setLocalMatrix(matrix);
    }

    public final void f() {
        float f10 = this.f35396h ? this.f35397i : 0.0f;
        this.f35404p.setShadowLayer(f10, this.f35398j, this.f35399k, this.f35400l);
        this.f35405q.setShadowLayer(f10, this.f35398j, this.f35399k, this.f35400l);
    }

    @Override // android.view.View
    public boolean isSelected() {
        return this.f35392d;
    }

    @Override // android.widget.ImageView, android.view.View
    public void onDraw(Canvas canvas) {
        int i10;
        int i11;
        int i12;
        Bitmap bitmap = this.f35402n;
        if (bitmap == null || bitmap.getHeight() == 0 || this.f35402n.getWidth() == 0) {
            return;
        }
        int i13 = this.f35394f;
        int width = getWidth() < getHeight() ? getWidth() : getHeight();
        this.f35394f = width;
        if (i13 != width) {
            e();
        }
        this.f35403o.setShader(this.f35401m);
        int i14 = this.f35394f;
        int i15 = i14 / 2;
        if (!this.f35391c || !this.f35392d) {
            if (this.f35390b) {
                i11 = this.f35393e;
                i12 = (i14 - (i11 * 2)) / 2;
                this.f35403o.setColorFilter(null);
                int i16 = i11 / 2;
                float f10 = i16 + 0;
                int i17 = this.f35394f;
                canvas.drawArc(new RectF(f10, f10, i17 - i16, i17 - i16), 360.0f, 360.0f, false, this.f35404p);
            } else {
                this.f35403o.setColorFilter(null);
                i10 = 0;
            }
            float f11 = i15 + i10;
            canvas.drawCircle(f11, f11, (this.f35394f - (i10 * 2)) / 2, this.f35403o);
        }
        i11 = this.f35395g;
        int i18 = i11 * 2;
        i12 = (i14 - i18) / 2;
        this.f35403o.setColorFilter(this.f35406r);
        float f12 = i12 + i11;
        canvas.drawCircle(f12, f12, (((this.f35394f - i18) / 2) + i11) - 4.0f, this.f35405q);
        int i19 = i11;
        i15 = i12;
        i10 = i19;
        float f13 = i15 + i10;
        canvas.drawCircle(f13, f13, (this.f35394f - (i10 * 2)) / 2, this.f35403o);
    }

    public void setBorderColor(int i10) {
        Paint paint = this.f35404p;
        if (paint != null) {
            paint.setColor(i10);
        }
        invalidate();
    }

    public void setBorderWidth(int i10) {
        this.f35393e = i10;
        Paint paint = this.f35404p;
        if (paint != null) {
            paint.setStrokeWidth(i10);
        }
        requestLayout();
        invalidate();
    }

    public void setSelectorColor(int i10) {
        this.f35406r = new PorterDuffColorFilter(i10, PorterDuff.Mode.SRC_ATOP);
        invalidate();
    }

    public void setSelectorStrokeColor(int i10) {
        Paint paint = this.f35405q;
        if (paint != null) {
            paint.setColor(i10);
        }
        invalidate();
    }

    public void setSelectorStrokeWidth(int i10) {
        this.f35395g = i10;
        requestLayout();
        invalidate();
    }

    public void setShadowEnabled(boolean z10) {
        this.f35396h = z10;
        f();
    }

    public final int c(int i10) {
        int mode = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        if (mode != 1073741824 && mode != Integer.MIN_VALUE) {
            size = this.f35394f;
        }
        return size + 2;
    }

    public final int d(int i10) {
        int mode = View.MeasureSpec.getMode(i10);
        int size = View.MeasureSpec.getSize(i10);
        if (mode != 1073741824 && mode != Integer.MIN_VALUE) {
            return this.f35394f;
        }
        return size;
    }

    @Override // android.view.View
    public boolean dispatchTouchEvent(MotionEvent motionEvent) {
        if (!isClickable()) {
            this.f35392d = false;
            return super.onTouchEvent(motionEvent);
        }
        int action = motionEvent.getAction();
        if (action != 0) {
            if (action == 1 || action == 3 || action == 4 || action == 8) {
                this.f35392d = false;
            }
        } else {
            this.f35392d = true;
        }
        invalidate();
        return super.dispatchTouchEvent(motionEvent);
    }

    @Override // android.widget.ImageView, android.view.View
    public void onMeasure(int i10, int i11) {
        setMeasuredDimension(d(i10), c(i11));
    }

    @Override // android.widget.ImageView
    public void setImageBitmap(Bitmap bitmap) {
        super.setImageBitmap(bitmap);
        this.f35402n = bitmap;
        if (this.f35394f > 0) {
            e();
        }
    }

    @Override // android.widget.ImageView
    public void setImageDrawable(Drawable drawable) {
        super.setImageDrawable(drawable);
        this.f35402n = a(getDrawable());
        if (this.f35394f > 0) {
            e();
        }
    }

    @Override // android.widget.ImageView
    public void setImageResource(int i10) {
        super.setImageResource(i10);
        this.f35402n = a(getDrawable());
        if (this.f35394f > 0) {
            e();
        }
    }

    @Override // android.widget.ImageView
    public void setImageURI(Uri uri) {
        super.setImageURI(uri);
        this.f35402n = a(getDrawable());
        if (this.f35394f > 0) {
            e();
        }
    }
}
