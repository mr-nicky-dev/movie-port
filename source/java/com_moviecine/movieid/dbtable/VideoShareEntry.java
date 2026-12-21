package com.moviecine.movieid.dbtable;

import androidx.databinding.BaseObservable;
import jl.b;
import jl.f;
import mj.i;

/* JADX INFO: compiled from: VideoShareEntry.kt */
/* JADX INFO: loaded from: classes9.dex */
@f(name = VideoShareEntry.TABLE_NAME)
public final class VideoShareEntry extends BaseObservable {
    public static final Companion Companion = new Companion(null);
    public static final String ID = "id";
    public static final String NAME = "name";
    public static final String TABLE_NAME = "video_share";

    /* JADX INFO: renamed from: id, reason: collision with root package name */
    @b(name = "id")
    private int f34371id;

    @b(name = "name")
    private String name;

    /* JADX INFO: compiled from: VideoShareEntry.kt */
    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(i iVar) {
            this();
        }
    }

    public final int getId() {
        return this.f34371id;
    }

    public final String getName() {
        return this.name;
    }

    public final void setId(int i10) {
        this.f34371id = i10;
    }

    public final void setName(String str) {
        this.name = str;
    }

    public String toString() {
        return "VideoShareEntry{id=" + this.f34371id + ", name='" + this.name + "'}";
    }
}
