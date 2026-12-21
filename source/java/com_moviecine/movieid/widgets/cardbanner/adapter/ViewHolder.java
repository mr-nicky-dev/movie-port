package com.moviecine.movieid.widgets.cardbanner.adapter;

import android.view.View;
import android.widget.TextView;
import com.moviecine.movie_id.R;
import com.moviecine.movieid.widgets.cardbanner.view.RoundedImageView;
import mj.p;

/* JADX INFO: compiled from: ViewHolder.kt */
/* JADX INFO: loaded from: classes6.dex */
public final class ViewHolder extends BannerViewHolder {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public RoundedImageView f35473l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public TextView f35474m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public TextView f35475n;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ViewHolder(View view) {
        super(view);
        p.j(view, "itemView");
        View viewFindViewById = view.findViewById(R.id.item_img);
        p.h(viewFindViewById, "null cannot be cast to non-null type com.moviecine.movieid.widgets.cardbanner.view.RoundedImageView");
        this.f35473l = (RoundedImageView) viewFindViewById;
        View viewFindViewById2 = view.findViewById(R.id.main_text);
        p.h(viewFindViewById2, "null cannot be cast to non-null type android.widget.TextView");
        this.f35474m = (TextView) viewFindViewById2;
        View viewFindViewById3 = view.findViewById(R.id.subtitle_text);
        p.h(viewFindViewById3, "null cannot be cast to non-null type android.widget.TextView");
        this.f35475n = (TextView) viewFindViewById3;
    }

    public final TextView b() {
        return this.f35474m;
    }

    public final RoundedImageView c() {
        return this.f35473l;
    }

    public final TextView d() {
        return this.f35475n;
    }
}
