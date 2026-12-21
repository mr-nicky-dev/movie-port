package com.moviecine.movieid.widgets.viewpager;

import android.content.Context;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.viewpager.widget.PagerAdapter;
import com.moviecine.movie_id.R;
import com.moviecine.movieid.netbean.RecommandVideosEntity;
import java.util.List;
import ya.c;

/* JADX INFO: loaded from: classes5.dex */
public class GalleryAdapter extends PagerAdapter {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public List<RecommandVideosEntity> f36012h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public Context f36013i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public b f36014j;

    public class a implements View.OnClickListener {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ int f36015b;

        public a(int i10) {
            this.f36015b = i10;
        }

        @Override // android.view.View.OnClickListener
        public void onClick(View view) {
            Log.i("wangyi", "点击了");
            b bVar = GalleryAdapter.this.f36014j;
            if (bVar != null) {
                bVar.a(this.f36015b);
            }
        }
    }

    public interface b {
        void a(int i10);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public boolean isViewFromObject(View view, Object obj) {
        return view == obj;
    }

    public void a(b bVar) {
        this.f36014j = bVar;
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public void destroyItem(ViewGroup viewGroup, int i10, Object obj) {
        viewGroup.removeView((View) obj);
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public int getCount() {
        return this.f36012h.size();
    }

    @Override // androidx.viewpager.widget.PagerAdapter
    public Object instantiateItem(ViewGroup viewGroup, int i10) {
        View viewInflate = LayoutInflater.from(this.f36013i).inflate(R.layout.item_home_multiple_gallery_item_content, viewGroup, false);
        ImageView imageView = (ImageView) viewInflate.findViewById(R.id.item_img);
        TextView textView = (TextView) viewInflate.findViewById(R.id.tv_title);
        textView.setText(this.f36012h.get(i10).getName());
        c.c(this.f36013i, this.f36012h.get(i10).getCoverUrl(), R.drawable.ic_video_default, R.drawable.ic_video_default, imageView, false);
        viewInflate.setOnClickListener(new a(i10));
        viewGroup.addView(viewInflate);
        return viewInflate;
    }

    public GalleryAdapter(Context context, List<RecommandVideosEntity> list) {
        this.f36013i = context;
        this.f36012h = list;
    }
}
