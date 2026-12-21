package com.moviecine.movieid.widgets.viewpager;

import androidx.viewpager.widget.ViewPager;

/* JADX INFO: loaded from: classes2.dex */
public class MyOnPageChangeListener implements ViewPager.OnPageChangeListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ViewPager f36017b;

    @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
    public void onPageScrollStateChanged(int i10) {
    }

    @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
    public void onPageSelected(int i10) {
    }

    @Override // androidx.viewpager.widget.ViewPager.OnPageChangeListener
    public void onPageScrolled(int i10, float f10, int i11) {
        ViewPager viewPager = this.f36017b;
        if (viewPager != null) {
            viewPager.invalidate();
        }
    }

    public MyOnPageChangeListener(ViewPager viewPager) {
        this.f36017b = viewPager;
    }
}
