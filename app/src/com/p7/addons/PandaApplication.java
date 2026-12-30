package com.p7.addons;

import android.app.Application;
import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import java.io.File;

/** Run before the launcher, overlay service or signal receiver can read preferences. */
public final class PandaApplication extends Application {
    private static final String RESET = "reset_20302_done";

    @Override public void onCreate() {
        super.onCreate();
        resetFor232(this, ReleaseInfo.VERSION_CODE);
    }

    static void resetFor232(Context app, int versionCode) {
        // Exact release only. Users skipping this build keep their settings too.
        if (versionCode != 20302) return;
        SharedPreferences prefs = app.getSharedPreferences("cameraassist", MODE_PRIVATE);
        if (prefs.getBoolean(RESET, false)) return;

        // Only app-owned state. Download exports and system permissions are untouched.
        InstallationKey.reset(app);
        File[] packages = new File(app.getFilesDir(), AppUpdater.UPLOAD_DIR).listFiles();
        if (packages != null) for (File file : packages) {
            if (file.isFile() && !file.delete()) Log.w("P7Addons", "Update cache cleanup failed");
        }
        UpdateInstaller.cleanup(app);
        app.deleteSharedPreferences("p7_update_handoff");

        // A normal upgrade would otherwise select legacy camera defaults.
        // Persist the reset and its receipt in the same preferences transaction.
        SharedPreferences.Editor edit = prefs.edit().clear()
                .putBoolean("ce36_initialized", true).putBoolean("bsd_auto_overlay", false);
        ProfileStore.freshView(edit);
        if (!edit.putBoolean(RESET, true).commit()) Log.e("P7Addons", "Reset could not be persisted");
    }
}