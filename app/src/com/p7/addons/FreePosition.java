package com.p7.addons;

import android.content.SharedPreferences;

/** Free layout keeps dimensions per slot and stores coordinates per camera. */
public final class FreePosition {
    private FreePosition() {}
    private static final String[] KEYS={"overlay_pos_x","overlay_pos_y","overlay_pos_recorded",
            "last_pos_x","last_pos_y"};

    public static String readPrefix(SharedPreferences prefs,String slot,String side) {
        if(!"LEFT".equals(side) && !"RIGHT".equals(side)) return slot;
        String key=slot+("LEFT".equals(side)?"l_":"r_");
        // Older editors sometimes wrote both sets on drag, but only the
        // slot on Done. Don't mix coordinates from two different saves.
        return prefs.getBoolean(key+"overlay_pos_recorded",false)
                && prefs.contains(key+"overlay_pos_x") && prefs.contains(key+"overlay_pos_y")
                ?key:slot;
    }

    public static String primaryKey(String direction,String suffix) {
        // Legacy drag passes its already selected left_/right_ key prefix.
        if("left_".equals(direction)||"LEFT".equals(direction)) return "pa_l_"+suffix;
        if("right_".equals(direction)||"RIGHT".equals(direction)) return "pa_r_"+suffix;
        return "manual_"+suffix;
    }

    public static void reset(SharedPreferences.Editor edit) {
        for(String slot:new String[]{"pa_","pb_","pa_l_","pa_r_","pb_l_","pb_r_"})
            for(String key:KEYS) edit.remove(slot+key);
    }
}
