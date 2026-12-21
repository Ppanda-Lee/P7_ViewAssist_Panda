package com.p7.addons;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.drawable.GradientDrawable;
import android.os.SystemClock;
import android.util.DisplayMetrics;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;
import android.widget.TextView;

/** Only the text bars use these readings. Image and sound alerts keep their own paths. */
public final class WarningBars {
    static final String ALWAYS = "bsd_show_always";
    private static final BsdReading EMPTY = new BsdReading(0,false,false,false,false);
    private static volatile BsdReading latest = EMPTY;
    private WarningBars() {}

    /** Called after loading saved coordinates, on reset and before every drag update. */
    public static void fit(Context context, WindowManager.LayoutParams lp) {
        WindowManager wm = (WindowManager)context.getSystemService(Context.WINDOW_SERVICE);
        DisplayMetrics screen = new DisplayMetrics();
        wm.getDefaultDisplay().getRealMetrics(screen);
        boolean left = (lp.gravity & Gravity.HORIZONTAL_GRAVITY_MASK) == Gravity.LEFT;
        lp.gravity = Gravity.TOP | (left ? Gravity.LEFT : Gravity.RIGHT);
        lp.flags &= ~WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS;
        WarningBarLayout box = new WarningBarLayout(screen.widthPixels, screen.heightPixels,
                lp.width, lp.height, left, lp.x, lp.y);
        lp.width = box.width;
        lp.height = box.height;
        lp.x = box.x;
        lp.y = box.y;
    }

    public static int dragDelta(boolean left, int dx) {
        return WarningBarLayout.dragDelta(left, dx);
    }

    static void clear() { latest = EMPTY; }

    static String report() {
        return latest.report(SystemClock.elapsedRealtime());
    }

    /** Called on the polling thread before the base layer merges missing sides. */
    public static void sample(boolean validL, boolean validR, boolean alertL, boolean alertR) {
        latest = new BsdReading(SystemClock.elapsedRealtime(),validL,validR,alertL,alertR);
    }

    /** Replace the stock layout's initial alert text before attaching either window. */
    public static void prepare(View left, View right) {
        new Bar(left, "左侧").show(BsdReading.State.UNKNOWN);
        new Bar(right, "右侧").show(BsdReading.State.UNKNOWN);
    }

    public static void update(View left, View right, boolean always, boolean unknown) {
        BsdReading reading = unknown ? EMPTY : latest;
        long now = SystemClock.elapsedRealtime();
        ((Bar)left.getTag()).bind(reading, true, always, now);
        ((Bar)right.getTag()).bind(reading, false, always, now);
    }

    private static final class Bar implements Runnable, View.OnAttachStateChangeListener,
            SharedPreferences.OnSharedPreferenceChangeListener {
        final View root;
        final SharedPreferences prefs;
        final String side;
        final TextView label;
        final GradientDrawable background = new GradientDrawable();
        BsdReading.State current;
        boolean always;

        Bar(View root, String side) {
            this.root = root;
            this.side = side;
            prefs = root.getContext().getSharedPreferences("cameraassist", 0);
            always = prefs.getBoolean(ALWAYS, false);
            root.addOnAttachStateChangeListener(this);
            // Pinned overlay_warning.xml, same id as the original SideWarning.setBar.
            label = root.findViewById(0x7f03004f);
            background.setCornerRadius(6f);
            root.setBackground(background);
            root.setTag(this);
        }

        // A change to the mode must also take effect when polling has stalled.
        @Override public void onViewAttachedToWindow(View v) {
            prefs.registerOnSharedPreferenceChangeListener(this);
            onSharedPreferenceChanged(prefs, ALWAYS);
        }

        @Override public void onViewDetachedFromWindow(View v) {
            prefs.unregisterOnSharedPreferenceChangeListener(this);
            root.removeCallbacks(this);
        }

        @Override public void onSharedPreferenceChanged(SharedPreferences settings, String key) {
            if (ALWAYS.equals(key)) {
                always = settings.getBoolean(ALWAYS, false);
                show(current);
            }
        }

        void bind(BsdReading sample, boolean left, boolean always, long now) {
            root.removeCallbacks(this);
            this.always = prefs.getBoolean(ALWAYS, always);
            show(sample.state(left,now));
            if (current != BsdReading.State.UNKNOWN)
                root.postDelayed(this, BsdReading.TIMEOUT_MS - (now - sample.at));
        }

        // Expire even if the poller stops sending callbacks altogether.
        @Override public void run() {
            if (root.isAttachedToWindow()) show(BsdReading.State.UNKNOWN);
        }

        void show(BsdReading.State next) {
            boolean changed = next != current;
            current = next;
            if (!next.visible(always)) {
                root.setVisibility(View.GONE);
                return;
            }
            if (!changed && root.getVisibility() == View.VISIBLE) return;
            boolean alert = next == BsdReading.State.ALERT;
            boolean unknown = next == BsdReading.State.UNKNOWN;
            label.setText(side + (alert ? "" : " · ") + next.label);
            label.setTextColor(0xffffffff);
            background.setColor(alert ? WarningBarLayout.ALERT_COLOR : unknown ? 0xed714800 : 0xdc354452);
            root.setVisibility(View.VISIBLE);
        }
    }
}
