package com.moviecine.movieid.widgets;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import android.widget.FrameLayout;
import com.moviecine.movieid.R$styleable;

/* JADX INFO: loaded from: classes8.dex */
public class MaxLayout extends FrameLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f35414b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public float f35415c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f35416d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35417e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public float f35418f;

    public MaxLayout(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public MaxLayout(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f35415c = -1.0f;
        this.f35416d = -1.0f;
        this.f35414b = context;
        c(attributeSet);
    }

    public final int a(int i10) {
        float f10 = this.f35415c;
        return (f10 > -1.0f && ((float) i10) > f10) ? (int) f10 : i10;
    }

    public final int b(int i10) {
        float f10 = this.f35416d;
        return (f10 > -1.0f && ((float) i10) > f10) ? (int) f10 : i10;
    }

    public final void c(AttributeSet attributeSet) {
        TypedArray typedArrayObtainStyledAttributes = this.f35414b.obtainStyledAttributes(attributeSet, R$styleable.MaxLayout);
        this.f35415c = typedArrayObtainStyledAttributes.getDimension(1, -1.0f);
        this.f35416d = typedArrayObtainStyledAttributes.getDimension(0, -1.0f);
        this.f35417e = typedArrayObtainStyledAttributes.getInt(3, 0);
        this.f35418f = typedArrayObtainStyledAttributes.getFloat(2, 0.0f);
        typedArrayObtainStyledAttributes.recycle();
    }

    public final boolean d() {
        int i10;
        return this.f35418f > 0.0f && ((i10 = this.f35417e) == 1 || i10 == 2);
    }

    public float getMaxHeight() {
        return this.f35415c;
    }

    public float getMaxWidth() {
        return this.f35416d;
    }

    public float getRatio() {
        return this.f35418f;
    }

    public int getRatioStandrad() {
        return this.f35417e;
    }

    public void setMaxHeight(float f10) {
        this.f35415c = f10;
    }

    public void setMaxWidth(float f10) {
        this.f35416d = f10;
    }

    public void setRatio(float f10) {
        this.f35418f = f10;
    }

    public void setRatioStandrad(int i10) {
        this.f35417e = i10;
    }

    @Override // android.widget.FrameLayout, android.view.View
    public void onMeasure(int i10, int i11) {
        int iB;
        int iA;
        boolean zD = d();
        if (this.f35416d <= -1.0f && this.f35415c <= -1.0f && !zD) {
            super.onMeasure(i10, i11);
            return;
        }
        int mode = View.MeasureSpec.getMode(i11);
        int size = View.MeasureSpec.getSize(i11);
        int mode2 = View.MeasureSpec.getMode(i10);
        int size2 = View.MeasureSpec.getSize(i10);
        Log.d("MaxLayout", "origin onMeasure: widthSize =" + size2 + "heightSize = " + size);
        int i12 = this.f35417e;
        if (i12 == 1) {
            iB = b(size2);
            float f10 = this.f35418f;
            if (f10 >= 0.0f) {
                size = (int) (iB * f10);
            }
            iA = a(size);
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(iB, mode2), View.MeasureSpec.makeMeasureSpec(iA, 1073741824));
        } else if (i12 == 2) {
            iA = a(size);
            float f11 = this.f35418f;
            if (f11 >= 0.0f) {
                size2 = (int) (iA * f11);
            }
            iB = b(size2);
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(iB, 1073741824), View.MeasureSpec.makeMeasureSpec(iA, mode));
        } else {
            iB = b(size2);
            iA = a(size);
            super.onMeasure(View.MeasureSpec.makeMeasureSpec(iB, mode2), View.MeasureSpec.makeMeasureSpec(iA, mode));
        }
        Log.d("MaxLayout", "adjust onMeasure: widthSize =" + iB + "heightSize = " + iA);
    }
}
