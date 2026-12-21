package com.p7.addons;

import android.app.UiModeManager;
import android.content.ComponentCallbacks;
import android.content.Context;
import android.content.res.Configuration;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.util.Log;

import java.util.Calendar;

/** 设置页、打灯服务、预览共用车机当前配置。天文回退参考 zgaiss/p7-8295-assistant。 */
public final class NightMode {
    private static final String TAG = "P7Night";
    private static final Resolver resolver = new Resolver();
    private static Reading logged;

    private NightMode() {}

    enum Reading {
        DAY(false,"车机配置"), NIGHT(true,"车机配置"),
        FIXED_DAY(false,"车机指定"), FIXED_NIGHT(true,"车机指定"),
        SUN_DAY(false,"日出日落估算"), SUN_NIGHT(true,"日出日落估算"),
        CLOCK_DAY(false,"时段估算"), CLOCK_NIGHT(true,"时段估算");

        final boolean night;
        final String source;
        Reading(boolean night, String source) { this.night=night; this.source=source; }
        String describe() { return "昼夜判断  " + (night ? "夜间" : "白天") + "  ·  " + source; }
    }

    static final class Resolver {
        private Reading last;
        private long lastValid;
        private long nextEstimate;
        private Reading estimate;

        // Always check effective configuration first. A temporarily undefined
        // mask during a configuration change must not flip the tone twice.
        Reading current(int uiMode, long now) {
            int mask=uiMode & Configuration.UI_MODE_NIGHT_MASK;
            if (mask==Configuration.UI_MODE_NIGHT_YES || mask==Configuration.UI_MODE_NIGHT_NO) {
                last=mask==Configuration.UI_MODE_NIGHT_YES ? Reading.NIGHT : Reading.DAY;
                lastValid=now;
                nextEstimate=0;
                return last;
            }
            return last!=null && now-lastValid<1500 ? last : null;
        }

        Reading fallback(int mode, Boolean solarNight, int hour) {
            if (mode==UiModeManager.MODE_NIGHT_YES) return Reading.FIXED_NIGHT;
            if (mode==UiModeManager.MODE_NIGHT_NO) return Reading.FIXED_DAY;
            if (solarNight!=null) return solarNight ? Reading.SUN_NIGHT : Reading.SUN_DAY;
            return hour<6 || hour>=18 ? Reading.CLOCK_NIGHT : Reading.CLOCK_DAY;
        }

        Reading resolve(Context context, long now) {
            int uiMode=0;
            try {
                Context app=context.getApplicationContext();
                uiMode=(app!=null ? app : context).getResources().getConfiguration().uiMode;
            } catch (RuntimeException ignored) {}
            Reading effective=current(uiMode,now);
            if (effective!=null) return effective;
            if (estimate!=null && now<nextEstimate) return estimate;
            int mode=-1;
            try {
                UiModeManager um=(UiModeManager)context.getSystemService(Context.UI_MODE_SERVICE);
                if (um!=null) mode=um.getNightMode();
            } catch (RuntimeException ignored) {}
            Boolean bySun=(mode==UiModeManager.MODE_NIGHT_YES || mode==UiModeManager.MODE_NIGHT_NO)
                    ? null : nightBySun();
            estimate=fallback(mode,bySun,Calendar.getInstance().get(Calendar.HOUR_OF_DAY));
            nextEstimate=now+1000;
            return estimate;
        }
    }

    static synchronized Reading read(Context context) {
        Reading result=resolver.resolve(context,SystemClock.elapsedRealtime());
        if (logged!=result) {
            logged=result;
            Log.i(TAG,result.describe());
        }
        return result;
    }

    public static boolean isNight(Context context) { return read(context).night; }

    // The activity and service have independent lifetimes. Post to the main
    // queue so resources are updated and a paused owner can cancel the work.
    static final class Watcher implements ComponentCallbacks, Runnable {
        private final Context app;
        private final Handler handler=new Handler(Looper.getMainLooper());
        private Runnable action;

        Watcher(Context owner, Runnable action) {
            app=owner.getApplicationContext();
            this.action=action;
            try { app.registerComponentCallbacks(this); }
            catch (RuntimeException e) { Log.w(TAG,"无法监听配置变化，使用定时检查",e); }
        }

        @Override public void onConfigurationChanged(Configuration config) {
            synchronized (NightMode.class) { resolver.nextEstimate=0; }
            handler.removeCallbacks(this);
            handler.post(this);
        }
        @Override public void onLowMemory() {}
        @Override public void run() { if (action!=null) action.run(); }
        void close() {
            action=null;
            handler.removeCallbacks(this);
            try { app.unregisterComponentCallbacks(this); }
            catch (RuntimeException e) { Log.w(TAG,"注销配置监听失败",e); }
        }
    }

    /** 自动档：按经纬度算日出日落；经纬度不可用返回 null。 */
    private static Boolean nightBySun() {
        double lat = numProp("persist.sys.theme.latitude");
        double lon = numProp("persist.sys.theme.longitude");
        if (Double.isNaN(lat) || Double.isNaN(lon) || Math.abs(lat)>90 || Math.abs(lon)>180) {
            return null;
        }
        if (Math.abs(lat) < 0.01 && Math.abs(lon) < 0.01) {
            return null;
        }
        Calendar now = Calendar.getInstance();
        double rise = sunEvent(now, lat, lon, true);
        double set = sunEvent(now, lat, lon, false);
        if (Double.isNaN(rise) || Double.isNaN(set)) {
            return null;
        }
        double hour = now.get(Calendar.HOUR_OF_DAY) + now.get(Calendar.MINUTE) / 60.0;
        boolean day = rise<=set ? hour>=rise && hour<set : hour>=rise || hour<set;
        return Boolean.valueOf(!day);
    }

    private static double numProp(String key) {
        try {
            String value = getSystemProperty(key);
            if (value == null || value.trim().isEmpty()) {
                return Double.NaN;
            }
            return Double.parseDouble(value.trim());
        } catch (Throwable t) {
            return Double.NaN;
        }
    }

    /** NOAA 简化算法：返回本地小时（0–24）；极昼/极夜返回 NaN。 */
    private static double sunEvent(Calendar day, double lat, double lon, boolean isRise) {
        int n = day.get(Calendar.DAY_OF_YEAR);
        double tzH = day.getTimeZone().getOffset(day.getTimeInMillis()) / 3600000.0;
        double lngHour = lon / 15.0;
        double t = n + ((isRise ? 6 : 18) - lngHour) / 24.0;
        double m = 0.9856 * t - 3.289;
        double l = m + 1.916 * Math.sin(Math.toRadians(m))
                + 0.020 * Math.sin(Math.toRadians(2 * m)) + 282.634;
        l = ((l % 360) + 360) % 360;
        double ra = Math.toDegrees(Math.atan(0.91764 * Math.tan(Math.toRadians(l))));
        ra = ((ra % 360) + 360) % 360;
        ra += (Math.floor(l / 90) * 90) - (Math.floor(ra / 90) * 90);
        ra /= 15.0;
        double sinDec = 0.39782 * Math.sin(Math.toRadians(l));
        double cosDec = Math.cos(Math.asin(sinDec));
        double zenith = Math.toRadians(90.833);
        double cosH = (Math.cos(zenith) - sinDec * Math.sin(Math.toRadians(lat)))
                / (cosDec * Math.cos(Math.toRadians(lat)));
        if (cosH > 1 || cosH < -1) {
            return Double.NaN;
        }
        double h = isRise
                ? 360 - Math.toDegrees(Math.acos(cosH))
                : Math.toDegrees(Math.acos(cosH));
        h /= 15.0;
        double tt = h + ra - 0.06571 * t - 6.622;
        double utc = ((tt - lngHour) % 24 + 24) % 24;
        return ((utc + tzH) % 24 + 24) % 24;
    }

    private static String getSystemProperty(String key) {
        try {
            Class<?> cls = Class.forName("android.os.SystemProperties");
            java.lang.reflect.Method method = cls.getMethod("get", String.class);
            Object value = method.invoke(null, key);
            return value == null ? null : value.toString();
        } catch (Throwable t) {
            return null;
        }
    }
}
