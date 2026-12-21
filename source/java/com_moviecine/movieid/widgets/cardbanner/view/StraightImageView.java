package com.moviecine.movieid.widgets.cardbanner.view;

import android.annotation.SuppressLint;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.os.Bundle;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.Log;
import android.widget.ImageView;
import io.bidmachine.ads.networks.gam_dynamic.GAMConfig;
import mj.i;
import mj.p;

/* JADX INFO: compiled from: StraightImageView.kt */
/* JADX INFO: loaded from: classes10.dex */
@SuppressLint({"AppCompatCustomView"})
public final class StraightImageView extends ImageView {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public static final a f35498j = new a(null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f35499b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35500c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Paint f35501d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35502e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Matrix f35503f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public BitmapShader f35504g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f35505h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public RectF f35506i;

    /* JADX INFO: compiled from: StraightImageView.kt */
    public static final class a {
        public a() {
        }

        public /* synthetic */ a(i iVar) {
            this();
        }
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public StraightImageView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        p.j(context, GAMConfig.KEY_CONTEXT);
        this.f35499b = 1;
        this.f35503f = new Matrix();
        Paint paint = new Paint();
        this.f35501d = paint;
        paint.setAntiAlias(true);
    }

    public final Bitmap a(Drawable drawable) {
        if (drawable instanceof BitmapDrawable) {
            Bitmap bitmap = ((BitmapDrawable) drawable).getBitmap();
            p.i(bitmap, "getBitmap(...)");
            return bitmap;
        }
        int intrinsicWidth = drawable.getIntrinsicWidth();
        int intrinsicHeight = drawable.getIntrinsicHeight();
        Bitmap bitmapCreateBitmap = Bitmap.createBitmap(intrinsicWidth, intrinsicHeight, Bitmap.Config.ARGB_8888);
        p.i(bitmapCreateBitmap, "createBitmap(...)");
        Canvas canvas = new Canvas(bitmapCreateBitmap);
        drawable.setBounds(0, 0, intrinsicWidth, intrinsicHeight);
        drawable.draw(canvas);
        return bitmapCreateBitmap;
    }

    @Override // android.widget.ImageView, android.view.View
    public void onDraw(Canvas canvas) {
        p.j(canvas, "canvas");
        Log.e("TAG", "onDraw");
        if (getDrawable() == null) {
            return;
        }
        b();
        if (this.f35499b != 1) {
            int i10 = this.f35502e;
            canvas.drawCircle(i10, i10, i10, this.f35501d);
        } else {
            RectF rectF = this.f35506i;
            p.g(rectF);
            int i11 = this.f35500c;
            canvas.drawRoundRect(rectF, i11, i11, this.f35501d);
        }
    }

    @Override // android.view.View
    public void onRestoreInstanceState(Parcelable parcelable) {
        p.j(parcelable, "state");
        if (!(parcelable instanceof Bundle)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        Bundle bundle = (Bundle) parcelable;
        super.onRestoreInstanceState(bundle.getParcelable("state_instance"));
        this.f35499b = bundle.getInt("state_type");
        this.f35500c = bundle.getInt("state_border_radius");
    }

    @Override // android.view.View
    public Parcelable onSaveInstanceState() {
        Bundle bundle = new Bundle();
        bundle.putParcelable("state_instance", super.onSaveInstanceState());
        bundle.putInt("state_type", this.f35499b);
        bundle.putInt("state_border_radius", this.f35500c);
        return bundle;
    }

    public final void setBorderRadius(int i10) {
        va.a aVar = va.a.f79081a;
        Context context = getContext();
        p.i(context, "getContext(...)");
        int iA = aVar.a(context, i10);
        if (this.f35500c != iA) {
            this.f35500c = iA;
            invalidate();
        }
    }

    public final void setType(int i10) {
        if (this.f35499b != i10) {
            this.f35499b = i10;
            if (i10 != 1 && i10 != 0) {
                this.f35499b = 0;
            }
            requestLayout();
        }
    }

    public final void b() {
        Drawable drawable = getDrawable();
        if (drawable == null) {
            return;
        }
        Bitmap bitmapA = a(drawable);
        Shader.TileMode tileMode = Shader.TileMode.CLAMP;
        this.f35504g = new BitmapShader(bitmapA, tileMode, tileMode);
        int i10 = this.f35499b;
        float fMax = 1.0f;
        if (i10 == 0) {
            fMax = (this.f35505h * 1.0f) / Math.min(bitmapA.getWidth(), bitmapA.getHeight());
        } else if (i10 == 1 && (bitmapA.getWidth() != getWidth() || bitmapA.getHeight() != getHeight())) {
            fMax = Math.max((getWidth() * 1.0f) / bitmapA.getWidth(), (getHeight() * 1.0f) / bitmapA.getHeight());
        }
        this.f35503f.setScale(fMax, fMax);
        BitmapShader bitmapShader = this.f35504g;
        p.g(bitmapShader);
        bitmapShader.setLocalMatrix(this.f35503f);
        this.f35501d.setShader(this.f35504g);
    }

    @Override // android.widget.ImageView, android.view.View
    public void onMeasure(int i10, int i11) {
        super.onMeasure(i10, i11);
        if (this.f35499b == 0) {
            int iMin = Math.min(getMeasuredWidth(), getMeasuredHeight());
            this.f35505h = iMin;
            this.f35502e = iMin / 2;
            setMeasuredDimension(iMin, iMin);
        }
    }

    @Override // android.view.View
    public void onSizeChanged(int i10, int i11, int i12, int i13) {
        super.onSizeChanged(i10, i11, i12, i13);
        if (this.f35499b == 1) {
            this.f35506i = new RectF(0.0f, 0.0f, i10, i11);
        }
    }
}
