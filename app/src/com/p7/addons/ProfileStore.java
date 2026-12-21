package com.p7.addons;

import android.content.SharedPreferences;

final class ProfileStore {
    static final String REVISION = "view_revision";
    static final String LAST_LEFT = "last_profile_left";

    // Missing settings on an upgrade still mean the old defaults.
    static synchronized void initialize(android.content.Context context) {
        SharedPreferences prefs=context.getSharedPreferences("cameraassist",0);
        if(prefs.contains("ce36_initialized")) return;
        boolean fresh;
        try {
            android.content.pm.PackageInfo pkg=context.getPackageManager().getPackageInfo(context.getPackageName(),0);
            fresh=pkg.firstInstallTime==pkg.lastUpdateTime;
        } catch (android.content.pm.PackageManager.NameNotFoundException e) { return; }
        initialize(prefs,fresh);
    }

    static void initialize(SharedPreferences prefs,boolean fresh) {
        if(prefs.contains("ce36_initialized")) return;
        SharedPreferences.Editor edit=prefs.edit().putBoolean("ce36_initialized",true);
        if(fresh && !prefs.contains(REVISION) && !prefs.contains(SideView.WIDE)
                && !prefs.contains(BranchFisheyeHook.KEY_FISHEYE_SIDE)
                && !prefs.contains(BranchFisheyeHook.KEY_MIRROR)
                && !prefs.contains(BranchFisheyeHook.KEY_DEWARP)
                && !prefs.contains("lens_l_preset") && !prefs.contains("lens_r_preset")) {
            edit.putBoolean(BranchFisheyeHook.KEY_FISHEYE_SIDE,true)
                .putBoolean(BranchFisheyeHook.KEY_MIRROR,true)
                .putInt(BranchFisheyeHook.KEY_DEWARP,1)
                .putInt("lens_l_preset",ViewProfile.ROAD).putInt("lens_r_preset",ViewProfile.ROAD)
                .putInt(REVISION,1);
        }
        edit.apply();
    }
    private static String key(boolean left) { return left ? "lens_l_" : "lens_r_"; }

    static boolean hasCustom(SharedPreferences prefs,boolean left) {
        String k=key(left);
        return prefs.contains(k+"x") || prefs.contains(k+"span")
                || prefs.getInt(k+"preset",-1)==ViewProfile.CUSTOM;
    }

    static ViewProfile load(SharedPreferences prefs, boolean left) {
        int fallback = prefs.getBoolean(SideView.WIDE, true) ? 1 : 0;
        int preset = prefs.getInt(key(left)+"preset", fallback);
        return preset == ViewProfile.CUSTOM ? custom(prefs, left) : ViewProfile.preset(preset, left);
    }

    static ViewProfile custom(SharedPreferences prefs, boolean left) {
        String k = key(left);
        if(!prefs.contains(k+"x") && !prefs.contains(k+"span") &&
                prefs.getInt(k+"preset",-1)==ViewProfile.ROAD) return ViewProfile.preset(ViewProfile.ROAD,left).asCustom();
        ViewProfile base = ViewProfile.preset(1,left);
        return new ViewProfile(ViewProfile.CUSTOM, prefs.getInt(k+"x", base.x),
                prefs.getInt(k+"y",base.y), prefs.getInt(k+"rotation",base.rotation),
                prefs.getInt(k+"span",base.span), prefs.getInt(k+"correction",-1),
                prefs.getBoolean(k+"road",false));
    }

    static void save(SharedPreferences prefs, boolean left, ViewProfile selected, ViewProfile custom) {
        String k = key(left);
        SharedPreferences.Editor edit=prefs.edit().putInt(k+"preset", selected.preset);
        // Selecting a preset alone must not manufacture a custom view.
        if (custom!=null) edit.putBoolean(k+"road",custom.road)
                .putInt(k+"x", custom.x).putInt(k+"y", custom.y)
                .putInt(k+"rotation", custom.rotation).putInt(k+"span", custom.span)
                .putInt(k+"correction", custom.correction);
        edit.putInt(REVISION, prefs.getInt(REVISION,0)+1).apply();
    }
}
