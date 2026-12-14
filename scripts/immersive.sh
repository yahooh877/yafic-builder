#!/usr/bin/env bash
# Mengaktifkan immersive sticky mode Android (status bar dan navigation bar disembunyikan).
# Pemakaian: bash scripts/immersive.sh <applicationId>   (jalankan dari folder yang berisi android/)
set -e
APP_ID="$1"
f=$(find android/app/src/main/java -name MainActivity.java | head -1)
test -n "$f" || { echo "MainActivity.java tidak ditemukan"; exit 1; }
cat > "$f" <<EOF
package $APP_ID;
import android.os.Build;
import android.os.Bundle;
import android.view.Window;
import android.view.WindowManager;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.WindowInsetsControllerCompat;
import com.getcapacitor.BridgeActivity;
public class MainActivity extends BridgeActivity {
  @Override public void onCreate(Bundle b) { super.onCreate(b); hideBars(); }
  @Override public void onResume() { super.onResume(); hideBars(); }
  @Override public void onWindowFocusChanged(boolean focus) { super.onWindowFocusChanged(focus); if (focus) hideBars(); }
  private void hideBars() {
    Window w = getWindow();
    if (Build.VERSION.SDK_INT >= 28) w.getAttributes().layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
    WindowCompat.setDecorFitsSystemWindows(w, false);
    WindowInsetsControllerCompat c = WindowCompat.getInsetsController(w, w.getDecorView());
    c.setSystemBarsBehavior(WindowInsetsControllerCompat.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
    c.hide(WindowInsetsCompat.Type.systemBars());
  }
}
EOF
