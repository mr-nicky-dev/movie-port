package com.moviecine.movieid.db;

import e9.b;

/* JADX INFO: loaded from: classes4.dex */
public class LocalDataSourceImpl implements b {
    private static volatile LocalDataSourceImpl INSTANCE;

    public static void destroyInstance() {
        INSTANCE = null;
    }

    public static LocalDataSourceImpl getInstance() {
        if (INSTANCE == null) {
            synchronized (LocalDataSourceImpl.class) {
                if (INSTANCE == null) {
                    INSTANCE = new LocalDataSourceImpl();
                }
            }
        }
        return INSTANCE;
    }

    private LocalDataSourceImpl() {
    }
}
