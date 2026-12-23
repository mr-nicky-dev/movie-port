package com.mrnickydev.moviecine;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.app.AlertDialog;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.pm.ActivityInfo;
import android.graphics.Color;
import android.net.Uri;
import android.os.Bundle;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.webkit.JavascriptInterface;
import android.webkit.WebChromeClient;
import android.webkit.WebResourceRequest;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import android.widget.Toast;

import org.json.JSONObject;

import java.io.File;

/** Loads the hosted MovieCine site directly in a WebView with native update and Google login. */
public class MainActivity extends Activity {
    public static final String VERSION_NAME = "1.3.6";
    private static final String APP_URL = "https://movie.nickystore.my.id/";
    private static final String APP_HOST = "movie.nickystore.my.id";

    private static final String AUTH_PREFS = "moviecine_native_auth";
    private WebView webView;
    private FrameLayout root;
    private View fullscreenView;
    private WebChromeClient.CustomViewCallback fullscreenCallback;
    private String pendingToken;
    private String pendingUser;
    private int authRetry = 0;

    @SuppressLint({"SetJavaScriptEnabled", "AddJavascriptInterface"})
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bridge.init(this);
        ProgressStore.init(this);

        webView = new WebView(this);
        webView.setBackgroundColor(Color.parseColor("#09090C"));
        webView.setLayoutParams(new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        WebSettings s = webView.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setDatabaseEnabled(true);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setAllowFileAccess(false);
        s.setAllowContentAccess(false);
        s.setMixedContentMode(WebSettings.MIXED_CONTENT_NEVER_ALLOW);
        s.setCacheMode(WebSettings.LOAD_DEFAULT);
        s.setLoadWithOverviewMode(true);
        s.setUseWideViewPort(true);
        s.setUserAgentString(s.getUserAgentString() + " MovieCineApp/" + VERSION_NAME);
        webView.setWebChromeClient(new WebChromeClient() {
            @Override
            public void onShowCustomView(View view, CustomViewCallback callback) {
                if (fullscreenView != null) {
                    callback.onCustomViewHidden();
                    return;
                }
                fullscreenView = view;
                fullscreenCallback = callback;
                root.addView(view, new FrameLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
                webView.setVisibility(View.GONE);
            }

            @Override
            public void onHideCustomView() {
                exitFullscreen();
            }
        });
        webView.setWebViewClient(new WebViewClient() {
            @Override
            public boolean shouldOverrideUrlLoading(WebView view, WebResourceRequest request) {
                Uri uri = request.getUrl();
                String scheme = uri.getScheme() == null ? "" : uri.getScheme().toLowerCase();
                String host = uri.getHost();
                if (("https".equals(scheme) || "http".equals(scheme))
                        && host != null && host.equalsIgnoreCase(APP_HOST)) return false;
                if ("https".equals(scheme) || "http".equals(scheme)) {
                    try {
                        startActivity(new Intent(Intent.ACTION_VIEW, uri));
                    } catch (Exception ignored) { /* ignore */ }
                }
                return true;
            }

            @Override
            public void onPageFinished(WebView view, String url) {
                deliverPendingAuth();
            }
        });
        webView.addJavascriptInterface(new AppBridge(), "MovieCineApp");
        root = new FrameLayout(this);
        root.setBackgroundColor(Color.parseColor("#000000"));
        root.addView(webView, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.MATCH_PARENT));
        setContentView(root);

        handleAuthIntent(getIntent());
        restorePendingAuth();
        webView.loadUrl(APP_URL);
        checkForUpdate(true);
    }

    /** JS bridge used by the hosted site for Google login and app updates. */
    private final class AppBridge {
        @JavascriptInterface
        public String getVersion() {
            return VERSION_NAME;
        }

        @JavascriptInterface
        public void checkUpdate() {
            runOnUiThread(() -> checkForUpdate(false));
        }

        @JavascriptInterface
        public void setLandscape(final boolean enabled) {
            runOnUiThread(() -> {
                try {
                    setRequestedOrientation(enabled
                            ? ActivityInfo.SCREEN_ORIENTATION_SENSOR_LANDSCAPE
                            : ActivityInfo.SCREEN_ORIENTATION_UNSPECIFIED);
                } catch (Exception ignored) { /* ignore */ }
            });
        }

        @JavascriptInterface
        public void openGoogleLogin() {
            runOnUiThread(() -> {
                try {
                    Intent i = new Intent(Intent.ACTION_VIEW,
                            Uri.parse(APP_URL + "api/auth/google/start?app=1"));
                    i.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    startActivity(i);
                } catch (Exception e) {
                    Toast.makeText(MainActivity.this,
                            "Tidak ada browser untuk login Google", Toast.LENGTH_LONG).show();
                }
            });
        }
    }

    @Override
    protected void onNewIntent(Intent intent) {
        super.onNewIntent(intent);
        setIntent(intent);
        handleAuthIntent(intent);
        restorePendingAuth();
        deliverPendingAuth();
    }

    private void handleAuthIntent(Intent intent) {
        if (intent == null || intent.getData() == null) return;
        Uri data = intent.getData();
        if (!"moviecine".equals(data.getScheme()) || !"auth".equals(data.getHost())) return;
        String error = data.getQueryParameter("error");
        String token = data.getQueryParameter("token");
        if (error != null && !error.isEmpty()) {
            Toast.makeText(this, "Login Google gagal: " + error, Toast.LENGTH_LONG).show();
            return;
        }
        if (token != null && !token.isEmpty()) {
            String user = data.getQueryParameter("username");
            pendingToken = token;
            pendingUser = user == null ? "" : user;
            authRetry = 0;
            getSharedPreferences(AUTH_PREFS, MODE_PRIVATE).edit()
                    .putString("token", pendingToken)
                    .putString("username", pendingUser)
                    .apply();
        }
    }

    private void restorePendingAuth() {
        if (pendingToken != null) return;
        SharedPreferences prefs = getSharedPreferences(AUTH_PREFS, MODE_PRIVATE);
        String token = prefs.getString("token", null);
        if (token != null && !token.isEmpty()) {
            pendingToken = token;
            pendingUser = prefs.getString("username", "");
            authRetry = 0;
        }
    }

    private void deliverPendingAuth() {
        if (webView == null || pendingToken == null) return;
        final String token = pendingToken;
        final String user = pendingUser == null ? "" : pendingUser;
        String js = "(function(t,u){if(typeof window.__movieCineNativeAuth!=='function')return 'wait';"
                + "try{window.__movieCineNativeAuth(t,u);return 'ok';}catch(e){return 'wait';}})("
                + JSONObject.quote(token) + "," + JSONObject.quote(user) + ");";
        webView.evaluateJavascript(js, result -> {
            if (result != null && result.contains("ok")) {
                pendingToken = null;
                pendingUser = null;
                authRetry = 0;
                getSharedPreferences(AUTH_PREFS, MODE_PRIVATE).edit().clear().apply();
            } else if (authRetry < 60) {
                authRetry++;
                webView.postDelayed(this::deliverPendingAuth, 400);
            }
        });
    }

    private void checkForUpdate(boolean silent) {
        new Thread(() -> {
            try {
                final UpdateChecker.UpdateInfo info = UpdateChecker.check(VERSION_NAME);
                runOnUiThread(() -> {
                    if (isFinishing()) return;
                    if (info == null) {
                        if (!silent) {
                            Toast.makeText(this, "Aplikasi sudah versi terbaru", Toast.LENGTH_SHORT).show();
                        }
                        return;
                    }
                    showUpdateDialog(info);
                });
            } catch (Exception e) {
                if (!silent) {
                    runOnUiThread(() -> Toast.makeText(this,
                            "Gagal cek update: " + e.getMessage(), Toast.LENGTH_LONG).show());
                }
            }
        }).start();
    }

    private void showUpdateDialog(UpdateChecker.UpdateInfo info) {
        String notes = info.notes == null ? "" : info.notes.trim();
        if (notes.isEmpty()) notes = "Unduh dan pasang versi terbaru?";
        new AlertDialog.Builder(this)
                .setTitle("Update tersedia (v" + info.version + ")")
                .setMessage(notes)
                .setPositiveButton("Update Sekarang", (dialog, which) -> downloadUpdate(info))
                .setNegativeButton("Nanti", null)
                .show();
    }

    private void downloadUpdate(UpdateChecker.UpdateInfo info) {
        final AlertDialog progress = new AlertDialog.Builder(this)
                .setTitle("Mengunduh update")
                .setMessage("Menyiapkan...")
                .setCancelable(false)
                .create();
        progress.show();
        new Thread(() -> {
            try {
                File dest = new File(getExternalFilesDir(null), "MovieCine-update.apk");
                UpdateChecker.download(info.url, dest, (done, total) -> {
                    final int pct = total > 0 ? (int) Math.min(100, done * 100 / total) : 0;
                    runOnUiThread(() -> {
                        if (progress.isShowing()) progress.setMessage(pct + "%");
                    });
                });
                runOnUiThread(() -> {
                    if (progress.isShowing()) progress.dismiss();
                    Bridge.installApk(MainActivity.this, dest.getAbsolutePath());
                });
            } catch (Exception e) {
                runOnUiThread(() -> {
                    if (progress.isShowing()) progress.dismiss();
                    Toast.makeText(MainActivity.this,
                            "Gagal download update: " + e.getMessage(), Toast.LENGTH_LONG).show();
                });
            }
        }).start();
    }

    private void exitFullscreen() {
        if (fullscreenView == null) return;
        try {
            root.removeView(fullscreenView);
        } catch (Exception ignored) { /* ignore */ }
        fullscreenView = null;
        if (webView != null) webView.setVisibility(View.VISIBLE);
        if (fullscreenCallback != null) {
            try {
                fullscreenCallback.onCustomViewHidden();
            } catch (Exception ignored) { /* ignore */ }
            fullscreenCallback = null;
        }
    }

    @Override
    public void onBackPressed() {
        if (fullscreenView != null) {
            exitFullscreen();
            return;
        }
        if (webView == null) {
            super.onBackPressed();
            return;
        }
        if (webView.canGoBack()) {
            webView.goBack();
            return;
        }
        webView.evaluateJavascript(
                "(function(){"
                + "var f=document.getElementById('fs-exit-btn');"
                + "if(document.body.classList.contains('player-fs')&&f){f.click();return '1';}"
                + "var b=document.querySelector('[data-action=\\\"back-detail\\\"]')"
                + "||document.querySelector('.ghost-btn[data-action=\\\"home\\\"]');"
                + "if(b){b.click();return '1';}"
                + "var p=document.getElementById('video');"
                + "if(p&&!p.paused){try{p.pause();}catch(e){}return '1';}"
                + "return '0';})()",
                value -> {
                    if (value == null || !value.contains("1")) {
                        MainActivity.super.onBackPressed();
                    }
                });
    }

    @Override
    protected void onDestroy() {
        exitFullscreen();
        if (webView != null) {
            webView.destroy();
            webView = null;
        }
        super.onDestroy();
    }
}
