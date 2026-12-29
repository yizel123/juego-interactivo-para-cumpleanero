package mx.pixel.muertealasonce;

import android.app.Activity;
import android.os.Bundle;
import android.view.View;
import android.view.WindowManager;
import android.webkit.ValueCallback;
import android.webkit.WebSettings;
import android.webkit.WebView;

/** Muestra el juego, que va completo dentro de la app. Solo usa internet en el modo en línea. */
public class MainActivity extends Activity {
    private WebView web;

    @Override protected void onCreate(Bundle estado) {
        super.onCreate(estado);
        getWindow().addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON);
        if (android.os.Build.VERSION.SDK_INT >= 28) try { // usa también la franja de la cámara
            WindowManager.LayoutParams p = getWindow().getAttributes();
            p.getClass().getField("layoutInDisplayCutoutMode").setInt(p, 1);
            getWindow().setAttributes(p);
        } catch (Exception sinRecorte) { }
        web = new WebView(this);
        web.setBackgroundColor(0xff2b1420);
        web.setOverScrollMode(View.OVER_SCROLL_NEVER);
        WebSettings s = web.getSettings();
        s.setJavaScriptEnabled(true);
        s.setDomStorageEnabled(true);
        s.setMediaPlaybackRequiresUserGesture(false);
        s.setTextZoom(100);
        setContentView(web);
        web.loadUrl("file:///android_asset/index.html");
    }

    @Override public void onWindowFocusChanged(boolean foco) {
        super.onWindowFocusChanged(foco);
        if (foco) web.setSystemUiVisibility(View.SYSTEM_UI_FLAG_IMMERSIVE_STICKY | View.SYSTEM_UI_FLAG_FULLSCREEN
            | View.SYSTEM_UI_FLAG_HIDE_NAVIGATION | View.SYSTEM_UI_FLAG_LAYOUT_STABLE
            | View.SYSTEM_UI_FLAG_LAYOUT_FULLSCREEN | View.SYSTEM_UI_FLAG_LAYOUT_HIDE_NAVIGATION);
    }

    @Override protected void onPause() { super.onPause(); web.onPause(); web.pauseTimers(); }
    @Override protected void onResume() { super.onResume(); web.resumeTimers(); web.onResume(); }

    /** Atrás cierra la libreta o la trampa abierta; si no hay nada abierto, sale. */
    @Override public void onBackPressed() {
        web.evaluateJavascript("(function(){var a=['wrap','zoom'].some(function(i){var e=document.getElementById(i);return e&&!e.hidden});"
            + "if(a)dispatchEvent(new KeyboardEvent('keydown',{key:'Escape'}));return a})()", new ValueCallback<String>() {
                @Override public void onReceiveValue(String abierto) { if (!"true".equals(abierto)) moveTaskToBack(true); }
            });
    }
}
