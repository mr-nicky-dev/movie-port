package com.moviecine.movieid.download;

import androidx.databinding.BaseObservable;
import androidx.databinding.Bindable;
import com.mbridge.msdk.foundation.download.database.DownloadModel;
import com.moviecine.movieid.dbtable.SearchHistoryEntity;
import com.moviecine.movieid.netbean.DownloadListener;
import h9.a;
import jl.b;
import jl.f;

/* JADX INFO: loaded from: classes8.dex */
@f(name = "download_history")
public class DownloadEntity extends BaseObservable implements DownloadListener {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    @b(name = "url")
    public String f34374b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    @b(name = DownloadModel.FILE_NAME)
    public String f34375c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    @b(name = "origin_file_name")
    public String f34376d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    @b(name = "length")
    public long f34377e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    @b(name = "progress")
    public int f34378f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    @b(name = "curr_position")
    public long f34379g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    @b(name = "status")
    public int f34380h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    @b(name = "file_type")
    public int f34381i;

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    @b(name = SearchHistoryEntity.CREATE_TIME)
    public long f34382j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    @b(name = "local_path")
    public String f34383k;

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public void onCanceled() {
        j(5);
    }

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public void onFailed() {
        j(2);
    }

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public void onPaused() {
        j(4);
    }

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public void onSuccess() {
        j(1);
    }

    public long c() {
        return this.f34382j;
    }

    @Bindable
    public long d() {
        return this.f34379g;
    }

    @Bindable
    public String e() {
        return this.f34375c;
    }

    public int f() {
        return this.f34381i;
    }

    public String g() {
        return this.f34376d;
    }

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public long getLength() {
        return this.f34377e;
    }

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public String getLocalPath() {
        return this.f34383k;
    }

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public String getUrl() {
        return this.f34374b;
    }

    @Bindable
    public int h() {
        return this.f34380h;
    }

    public void i(long j10) {
        this.f34379g = j10;
        notifyPropertyChanged(1);
    }

    public void j(int i10) {
        this.f34380h = i10;
        notifyPropertyChanged(5);
        a.a().b(this.f34374b, this.f34375c, i10, this.f34379g, this.f34377e);
    }

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public void setLength(long j10) {
        this.f34377e = j10;
    }

    @Override // com.moviecine.movieid.netbean.DownloadListener
    public void setProgress(int i10) {
        this.f34378f = i10;
        notifyPropertyChanged(4);
        i((((long) i10) * this.f34377e) / 100);
    }

    public String toString() {
        return "DownloadEntity{fileName='" + this.f34375c + "'}";
    }
}
