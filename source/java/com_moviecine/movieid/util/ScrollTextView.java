package com.moviecine.movieid.util;

import android.animation.ObjectAnimator;
import android.content.Context;
import android.os.Handler;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.annotation.Nullable;
import com.moviecine.movie_id.R;
import java.util.List;

/* JADX INFO: loaded from: classes8.dex */
public class ScrollTextView extends LinearLayout {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public TextView f35338b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public TextView f35339c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public Handler f35340d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f35341e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35342f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35343g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f35344h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f35345i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public Runnable f35346j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public List<String> f35347k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f35348l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f35349m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f35350n;

    public class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public void run() {
            ScrollTextView scrollTextView = ScrollTextView.this;
            scrollTextView.f35341e = !scrollTextView.f35341e;
            if (ScrollTextView.this.f35348l == ScrollTextView.this.f35347k.size() - 1) {
                ScrollTextView.this.f35348l = 0;
            }
            if (ScrollTextView.this.f35341e) {
                ScrollTextView.this.f35338b.setText((CharSequence) ScrollTextView.this.f35347k.get(ScrollTextView.f(ScrollTextView.this)));
                ScrollTextView.this.f35339c.setText((CharSequence) ScrollTextView.this.f35347k.get(ScrollTextView.this.f35348l));
            } else {
                ScrollTextView.this.f35339c.setText((CharSequence) ScrollTextView.this.f35347k.get(ScrollTextView.f(ScrollTextView.this)));
                ScrollTextView.this.f35338b.setText((CharSequence) ScrollTextView.this.f35347k.get(ScrollTextView.this.f35348l));
            }
            ScrollTextView scrollTextView2 = ScrollTextView.this;
            scrollTextView2.f35342f = scrollTextView2.f35341e ? 0 : ScrollTextView.this.f35349m;
            ScrollTextView scrollTextView3 = ScrollTextView.this;
            scrollTextView3.f35343g = scrollTextView3.f35341e ? -ScrollTextView.this.f35349m : 0;
            ObjectAnimator.ofFloat(ScrollTextView.this.f35338b, "translationY", ScrollTextView.this.f35342f, ScrollTextView.this.f35343g).setDuration(300L).start();
            ScrollTextView scrollTextView4 = ScrollTextView.this;
            scrollTextView4.f35344h = scrollTextView4.f35341e ? ScrollTextView.this.f35349m : 0;
            ScrollTextView scrollTextView5 = ScrollTextView.this;
            scrollTextView5.f35345i = scrollTextView5.f35341e ? 0 : -ScrollTextView.this.f35349m;
            ObjectAnimator.ofFloat(ScrollTextView.this.f35339c, "translationY", ScrollTextView.this.f35344h, ScrollTextView.this.f35345i).setDuration(300L).start();
            ScrollTextView.this.f35340d.postDelayed(ScrollTextView.this.f35346j, 3000L);
        }
    }

    public ScrollTextView(Context context, @Nullable AttributeSet attributeSet) {
        this(context, attributeSet, 0);
    }

    public ScrollTextView(Context context, @Nullable AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f35341e = false;
        this.f35348l = 0;
        this.f35349m = 100;
        this.f35350n = false;
        View viewInflate = LayoutInflater.from(context).inflate(R.layout.widget_scroll_text_layout, this);
        this.f35338b = (TextView) viewInflate.findViewById(R.id.tv_banner1);
        this.f35339c = (TextView) viewInflate.findViewById(R.id.tv_banner2);
        this.f35340d = new Handler();
        this.f35346j = new a();
    }

    public static /* synthetic */ int f(ScrollTextView scrollTextView) {
        int i10 = scrollTextView.f35348l;
        scrollTextView.f35348l = i10 + 1;
        return i10;
    }

    public List<String> getList() {
        return this.f35347k;
    }

    public void setList(List<String> list) {
        this.f35347k = list;
        if (list.size() > 1) {
            list.add(list.get(0));
        }
    }

    public void t() {
        this.f35338b.setText(this.f35347k.get(0));
        if (this.f35347k.size() <= 1) {
            this.f35350n = false;
        } else {
            if (this.f35350n) {
                return;
            }
            this.f35350n = true;
            this.f35340d.postDelayed(this.f35346j, 3000L);
        }
    }

    public void u() {
        this.f35340d.removeCallbacks(this.f35346j);
        this.f35350n = false;
    }
}
