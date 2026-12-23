package com.mrnickydev.moviecine;

import android.annotation.SuppressLint;
import android.app.Activity;
import android.graphics.Color;
import android.os.Bundle;
import android.view.ViewGroup;
import android.webkit.WebChromeClient;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.webkit.WebViewClient;

/** Hosts the same web UI as public/ inside a lightweight WebView. */
public class MainActivity extends Activity {
    public static final String VERSION_NAME = "1.2.0";

    private WebView webView;

    @SuppressLint("SetJavaScriptEnabled")
    @Override
    protected void onCreate(Bundle savedInstanceState) {
        super.onCreate(savedInstanceState);
        Bridge.init(this);
        ProgressStore.init(this);
        int port = LocalProxy.start(this);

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
        s.setCacheMode(WebSettings.LOAD_DEFAULT);
        s.setLoadWithOverviewMode(true);
        s.setUseWideViewPort(true);
        // Marks the WebView so app.js can call the hosted account API directly.
        s.setUserAgentString(s.getUserAgentString() + " MovieCineApp/" + VERSION_NAME);
        webView.setWebChromeClient(new WebChromeClient());
        webView.setWebViewClient(new WebViewClient());
        setContentView(webView);
        webView.loadUrl("http://127.0.0.1:" + port + "/");
    }

    @Override
    public void onBackPressed() {
        if (webView == null) {
            super.onBackPressed();
            return;
        }
        webView.evaluateJavascript(
                "(function(){"
                + "var b=document.querySelector('[data-action=\"back-detail\"]')"
                + "||document.querySelector('.ghost-btn[data-action=\"home\"]');"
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
        if (webView != null) {
            webView.destroy();
            webView = null;
        }
        super.onDestroy();
    }
}
