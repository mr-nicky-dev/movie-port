package com.moviecine.movieid.widgets;

import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Log;
import android.view.View;
import androidx.core.internal.view.SupportMenu;
import com.applovin.sdk.AppLovinEventTypes;
import ha.j0;
import me.goldze.mvvmhabit.base.BaseApplication;

/* JADX INFO: loaded from: classes8.dex */
public class BatteryView extends View {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f35372b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35373c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f35374d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35375e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35376f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35377g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public RectF f35378h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public RectF f35379i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public float f35380j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public float f35381k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f35382l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public BroadcastReceiver f35383m;

    public class a extends BroadcastReceiver {
        public a() {
        }

        @Override // android.content.BroadcastReceiver
        public void onReceive(Context context, Intent intent) {
            int intExtra = intent.getIntExtra("status", -1);
            BatteryView.this.f35382l = intExtra == 2 || intExtra == 5;
            BatteryView.this.setPower(intent.getIntExtra(AppLovinEventTypes.USER_COMPLETED_LEVEL, -1) / intent.getIntExtra("scale", -1));
        }
    }

    public BatteryView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f35372b = 4;
        this.f35373c = 3;
        this.f35374d = j0.c(BaseApplication.getInstance()).f(65);
        this.f35375e = j0.c(BaseApplication.getInstance()).b(30);
        this.f35376f = 8;
        this.f35377g = 10;
        this.f35380j = 3.0f;
        this.f35383m = new a();
        c();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void setPower(float f10) {
        this.f35381k = f10;
        invalidate();
    }

    public final void c() {
        int i10 = this.f35373c;
        this.f35378h = new RectF(i10, i10, this.f35374d, this.f35375e - i10);
        Log.i("lum", "mMainRect: " + this.f35378h);
        this.f35379i = new RectF(this.f35378h.width() + ((float) (this.f35373c * 2)), (float) ((this.f35375e - this.f35377g) / 2), this.f35378h.width() + ((float) this.f35373c) + ((float) this.f35376f), (float) ((this.f35375e + this.f35377g) / 2));
        Log.i("lum", "mHeadRect: " + this.f35379i);
    }

    @Override // android.view.View
    public void onAttachedToWindow() {
        getContext().registerReceiver(this.f35383m, new IntentFilter("android.intent.action.BATTERY_CHANGED"));
        super.onAttachedToWindow();
    }

    @Override // android.view.View
    public void onDetachedFromWindow() {
        getContext().unregisterReceiver(this.f35383m);
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        Paint paint = new Paint();
        paint.setAntiAlias(true);
        paint.setColor(-1);
        paint.setTextSize(28.0f);
        Paint paint2 = new Paint();
        paint2.setStyle(Paint.Style.STROKE);
        paint2.setStrokeWidth(this.f35373c);
        paint2.setColor(-1);
        RectF rectF = this.f35378h;
        float f10 = this.f35380j;
        canvas.drawRoundRect(rectF, f10, f10, paint2);
        paint2.setStyle(Paint.Style.FILL);
        paint2.setColor(-1);
        canvas.drawRect(this.f35379i, paint2);
        Paint paint3 = new Paint();
        if (this.f35382l) {
            paint3.setColor(-16711936);
        } else if (this.f35381k < 0.2d) {
            paint3.setColor(SupportMenu.CATEGORY_MASK);
        } else {
            paint3.setColor(-1);
        }
        float f11 = this.f35381k;
        float fWidth = this.f35378h.width();
        int i10 = this.f35372b;
        int i11 = (int) (f11 * (fWidth - (i10 * 2)));
        RectF rectF2 = this.f35378h;
        float f12 = rectF2.left;
        canvas.drawRect(new Rect((int) (i10 + f12), (int) (rectF2.top + i10), (int) (f12 + i10 + i11), (int) (rectF2.bottom - i10)), paint3);
    }

    public BatteryView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f35372b = 4;
        this.f35373c = 3;
        this.f35374d = j0.c(BaseApplication.getInstance()).f(65);
        this.f35375e = j0.c(BaseApplication.getInstance()).b(30);
        this.f35376f = 8;
        this.f35377g = 10;
        this.f35380j = 3.0f;
        this.f35383m = new a();
        c();
    }
}
