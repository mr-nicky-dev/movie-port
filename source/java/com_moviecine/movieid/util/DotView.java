package com.moviecine.movieid.util;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import com.moviecine.movie_id.R;

/* JADX INFO: loaded from: classes2.dex */
public class DotView extends View {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public float f35328b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35329c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public float f35330d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f35331e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35332f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35333g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public float f35334h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Paint f35335i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public int f35336j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f35337k;

    public DotView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        a(context);
    }

    public void b(int i10, int i11) {
        this.f35332f = i10;
        this.f35333g = i11;
        this.f35334h = this.f35329c - ((((i11 - 1) * this.f35331e) + (i11 * this.f35330d)) + 70.0f);
        postInvalidate();
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        for (int i10 = 0; i10 < this.f35333g; i10++) {
            if (this.f35332f == i10) {
                this.f35335i.setColor(this.f35336j);
            } else {
                this.f35335i.setColor(this.f35337k);
            }
            int i11 = this.f35332f;
            if (i11 == i10) {
                float f10 = this.f35334h;
                float f11 = i10;
                float f12 = this.f35331e;
                float f13 = this.f35330d;
                canvas.drawRect((f11 * f12) + f10 + (f11 * f13), 0.0f, f10 + (f12 * f11) + (f11 * f13) + (2.0f * f13), f13 + 0.0f, this.f35335i);
            } else if (i11 > i10) {
                float f14 = this.f35334h;
                float f15 = i10;
                float f16 = this.f35331e;
                float f17 = this.f35330d;
                canvas.drawRect((f15 * f16) + f14 + (f15 * f17), 0.0f, f14 + (f16 * f15) + (f15 * f17) + f17, f17 + 0.0f, this.f35335i);
            } else if (i11 < i10) {
                float f18 = this.f35334h;
                float f19 = i10;
                float f20 = this.f35331e;
                float f21 = this.f35330d;
                canvas.drawRect((f19 * f20) + f18 + (f19 * f21) + f21, 0.0f, f18 + (f20 * f19) + (f19 * f21) + (2.0f * f21), f21 + 0.0f, this.f35335i);
            }
        }
    }

    public DotView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        a(context);
    }

    public final void a(Context context) {
        this.f35329c = getResources().getDisplayMetrics().widthPixels;
        float f10 = getResources().getDisplayMetrics().density;
        this.f35328b = f10;
        this.f35330d = 10.0f;
        this.f35331e = f10 * 5.0f;
        this.f35335i = new Paint();
        this.f35336j = getResources().getColor(R.color.color_commen);
        this.f35337k = getResources().getColor(R.color.color_e7e7e7);
    }
}
