package com.p7.addons;

import android.graphics.Outline;
import android.graphics.drawable.GradientDrawable;
import android.view.View;
import android.view.ViewOutlineProvider;

/** Clip the whole camera stack, even when the service replaces its TextureView. */
public final class OverlayCorners extends ViewOutlineProvider {
    // Both system panes on the 2400 x 1200 P7 display have a 16-physical-pixel radius.
    // The settings Activity overrides density, so dp would differ from the service.
    static final int RADIUS = 16;
    private static final OverlayCorners INSTANCE = new OverlayCorners();

    private OverlayCorners() {}

    @Override public void getOutline(View view, Outline out) {
        int w = view.getWidth(), h = view.getHeight();
        out.setRoundRect(0, 0, w, h, Math.min(RADIUS, Math.min(w, h) / 2f));
        out.setAlpha(0f); // Shape for clipping only, no elevation shadow.
    }

    public static void apply(View host) {
        host.setOutlineProvider(INSTANCE);
        host.setClipToOutline(true);
    }

    public static void applyWindow(View host) {
        // The base layout also rounds its background and original video at 24dp.
        if (host.getBackground() instanceof GradientDrawable) {
            ((GradientDrawable) host.getBackground().mutate()).setCornerRadius(RADIUS);
        }
        View video = host.findViewById(0x7f03003a);
        if (video != null) video.setClipToOutline(false);
        apply(host);
    }
}
