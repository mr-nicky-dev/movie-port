package com.moviecine.movieid.widgets;

import android.content.Context;
import android.util.AttributeSet;
import android.widget.ScrollView;
import ma.d;

/* JADX INFO: loaded from: classes10.dex */
public class ObservableScrollView extends ScrollView {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public d f35419b;

    public ObservableScrollView(Context context, AttributeSet attributeSet, int i10) {
        super(context, attributeSet, i10);
        this.f35419b = null;
    }

    public void setScrollViewListener(d dVar) {
        this.f35419b = dVar;
    }

    public ObservableScrollView(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        this.f35419b = null;
    }

    @Override // android.view.View
    public void onScrollChanged(int i10, int i11, int i12, int i13) {
        super.onScrollChanged(i10, i11, i12, i13);
        d dVar = this.f35419b;
        if (dVar != null) {
            dVar.a(this, i10, i11, i12, i13);
        }
    }
}
