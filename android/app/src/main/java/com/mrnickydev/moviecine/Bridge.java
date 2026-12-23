package com.mrnickydev.moviecine;

import android.content.Context;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
import android.provider.Settings;
import android.widget.Toast;

import java.io.FileInputStream;
import java.io.InputStream;
import java.io.OutputStream;

/** Small Java bridge for player launch, progress and APK updates. */
public final class Bridge {
    private static Context appCtx;

    private Bridge() {}

    public static void init(Context ctx) {
        if (ctx != null) {
            appCtx = ctx.getApplicationContext();
            ProgressStore.init(appCtx);
        }
    }

    /** Called from PlayerActivity when position changes or an episode ends. */
    public static void onProgress(String vodId, int episode, long positionMs,
                                  long durationMs, boolean completed) {
        if (appCtx == null || vodId == null || vodId.isEmpty()) return;
        try {
            ProgressStore.update(appCtx, vodId, episode,
                    positionMs / 1000.0, durationMs / 1000.0, completed,
                    null, null, null);
        } catch (Throwable ignored) {}
    }

    public static void play(Context ctx, String url, String title, String vodId, int episode,
                            String subtitleUrl, long startMs) {
        Intent i = new Intent(ctx, PlayerActivity.class);
        i.putExtra("url", url);
        i.putExtra("title", title);
        i.putExtra("vod_id", vodId);
        i.putExtra("episode", episode);
        i.putExtra("subtitle_url", subtitleUrl == null ? "" : subtitleUrl);
        i.putExtra("start_ms", startMs);
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        ctx.startActivity(i);
    }

    public static boolean canInstall(Context ctx) {
        if (Build.VERSION.SDK_INT < 26) return true;
        return ctx.getPackageManager().canRequestPackageInstalls();
    }

    public static void openInstallSettings(Context ctx) {
        if (Build.VERSION.SDK_INT < 26) return;
        Intent i = new Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES,
                Uri.parse("package:" + ctx.getPackageName()));
        i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
        ctx.startActivity(i);
    }

    public static void installApk(Context ctx, String path) {
        try {
            if (!canInstall(ctx)) {
                openInstallSettings(ctx);
                Toast.makeText(ctx, "Izinkan pemasangan aplikasi, lalu tekan Update lagi",
                        Toast.LENGTH_LONG).show();
                return;
            }
            android.content.pm.PackageInstaller installer =
                    ctx.getPackageManager().getPackageInstaller();
            android.content.pm.PackageInstaller.SessionParams params =
                    new android.content.pm.PackageInstaller.SessionParams(
                            android.content.pm.PackageInstaller.SessionParams.MODE_FULL_INSTALL);
            int id = installer.createSession(params);
            android.content.pm.PackageInstaller.Session session = installer.openSession(id);
            try {
                try (InputStream in = new FileInputStream(path);
                     OutputStream out = session.openWrite("base.apk", 0, -1)) {
                    byte[] buf = new byte[65536];
                    int n;
                    while ((n = in.read(buf)) > 0) {
                        out.write(buf, 0, n);
                    }
                    session.fsync(out);
                }
            } finally {
                session.close();
            }
            Intent result = new Intent(ctx, InstallResultReceiver.class);
            android.app.PendingIntent pending = android.app.PendingIntent.getBroadcast(
                    ctx, id, result,
                    android.app.PendingIntent.FLAG_UPDATE_CURRENT | android.app.PendingIntent.FLAG_MUTABLE);
            session.commit(pending.getIntentSender());
            Toast.makeText(ctx, "Membuka pemasang update...", Toast.LENGTH_SHORT).show();
        } catch (Exception e) {
            Toast.makeText(ctx, "Gagal memasang update: " + e.getMessage(), Toast.LENGTH_LONG).show();
        }
    }
}
