package com.moviecine.movieid.download;

import android.app.Service;
import android.content.Intent;
import android.os.Binder;
import android.os.IBinder;
import androidx.annotation.Nullable;
import ha.k0;
import j9.b;
import java.util.HashMap;

/* JADX INFO: loaded from: classes7.dex */
public class DownloadService extends Service {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public HashMap<String, Object> f34384b = new HashMap<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a f34385c = new a();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public c9.a f34386d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f34387e;

    public class a extends Binder {
        public a() {
        }
    }

    @Override // android.app.Service
    @Nullable
    public IBinder onBind(Intent intent) {
        return this.f34385c;
    }

    @Override // android.app.Service
    public void onCreate() {
        super.onCreate();
        b.a("DownloadService onCreate");
        this.f34387e = k0.a();
        this.f34386d = c9.a.a();
    }
}
