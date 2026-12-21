package com.p7.addons;

import android.graphics.Matrix;
import android.graphics.RenderEffect;
import android.graphics.RuntimeShader;
import android.os.Build;
import android.util.Log;
import android.view.TextureView;

import java.util.WeakHashMap;

/**
 * Experimental GPU fisheye undistortion for the side-rear view.
 *
 * <p>The existing view crop is affine, so it can rotate/zoom/mirror the image
 * but cannot straighten the barrel distortion.  On Android 13+ an AGSL
 * RuntimeShader can be attached as a RenderEffect to the TextureView.  The
 * shader maps every output pixel back through the crop transform, applies a
 * radial inverse-barrel remap around the camera's lens centre, and then maps
 * it forward again to sample the already cropped/mirrored TextureView content.
 * Everything runs on the GPU.
 *
 * <p>The strength coefficient is an approximation without camera calibration.
 * It is exposed as three levels and defaults to off; the UI cycles off/light/
 * medium/strong so it can be compared safely on the car.
 */
public final class FisheyeDewarp {

    private static final String TAG = "P7Addons";
    private static final float BUFFER_W = 1280f;
    private static final float BUFFER_H = 720f;
    private static final float LENS_CENTER_Y = 540f;
    private static final float LENS_RADIUS = 360f;


    private static final String SHADER =
            "uniform shader content;\n"
            + "uniform float3 A0;\n"
            + "uniform float3 A1;\n"
            + "uniform float3 I0;\n"
            + "uniform float3 I1;\n"
            + "uniform float2 lensCenter;\n"
            + "uniform float radius;\n"
            + "uniform float strength;\n"
            + "uniform float2 viewSize;\n"
            + "half4 main(float2 coord) {\n"
            + "    float3 q = float3(coord.x, coord.y, 1.0);\n"
            + "    float2 raw = float2(dot(I0, q), dot(I1, q));\n"
            + "    float2 d = (raw - lensCenter) / radius;\n"
            + "    float rr = dot(d, d);\n"
            + "    float2 corrected = lensCenter + d * (1.0 + strength * rr) * radius;\n"
            + "    float3 r = float3(corrected.x, corrected.y, 1.0);\n"
            + "    float2 samplePos = float2(dot(A0, r), dot(A1, r));\n"
            + "    samplePos = clamp(samplePos, float2(0.0, 0.0), viewSize - 1.0);\n"
            + "    return content.eval(samplePos);\n"
            + "}\n";

    private static final WeakHashMap<TextureView, Applied> APPLIED =
            new WeakHashMap<TextureView, Applied>();

    private static final class Applied {
        int level;
        Matrix transform;
        int width;
        int height;
        boolean mirror;
        String side;
        RuntimeShader shader;
        RenderEffect effect;
    }

    private FisheyeDewarp() {
    }

    /** RuntimeShader/RenderEffect are available from Android 13 (API 33). */
    public static boolean isSupported() {
        return Build.VERSION.SDK_INT >= 33;
    }

    /**
     * Apply (or update) the GPU distortion effect.  Must be called on the main
     * thread, with the same view-space crop transform that was passed to
     * TextureView.setTransform().
     */
    public static void apply(TextureView view, Matrix viewTransform,
                             String side, boolean mirror, int level) {
        if (Build.VERSION.SDK_INT < 33 || view == null || viewTransform == null) {
            return;
        }
        boolean left = "LEFT".equalsIgnoreCase(side);
        boolean right = "RIGHT".equalsIgnoreCase(side);
        int width = view.getWidth();
        int height = view.getHeight();
        if ((!left && !right) || width <= 0 || height <= 0 || level <= 0) {
            clear(view);
            return;
        }
        level = Math.min(level, 240);
        synchronized (APPLIED) {
            Applied old = APPLIED.get(view);
            if (old != null && old.level == level && old.width == width
                    && old.height == height && old.mirror == mirror
                    && side.equals(old.side) && viewTransform.equals(old.transform)) {
                try {
                    view.setRenderEffect(old.effect);
                } catch (Throwable ignored) {
                }
                return;
            }
            try {
                float[] a = forwardAffine(viewTransform, width, height);
                float det = a[0] * a[4] - a[1] * a[3];
                if (Math.abs(det) < 1.0e-7f) {
                    clear(view);
                    return;
                }
                float i00 = a[4] / det;
                float i01 = -a[1] / det;
                float i02 = (a[1] * a[5] - a[4] * a[2]) / det;
                float i10 = -a[3] / det;
                float i11 = a[0] / det;
                float i12 = (a[3] * a[2] - a[0] * a[5]) / det;

                RuntimeShader shader = new RuntimeShader(SHADER);
                shader.setFloatUniform("A0", a[0], a[1], a[2]);
                shader.setFloatUniform("A1", a[3], a[4], a[5]);
                shader.setFloatUniform("I0", i00, i01, i02);
                shader.setFloatUniform("I1", i10, i11, i12);
                shader.setFloatUniform("lensCenter", left ? 320f : 960f, LENS_CENTER_Y);
                shader.setFloatUniform("radius", LENS_RADIUS);
                shader.setFloatUniform("strength", -level / 1000f);
                shader.setFloatUniform("viewSize", (float) width, (float) height);
                RenderEffect effect =
                        RenderEffect.createRuntimeShaderEffect(shader, "content");
                view.setRenderEffect(effect);

                Applied applied = new Applied();
                applied.level = level;
                applied.transform = new Matrix(viewTransform);
                applied.width = width;
                applied.height = height;
                applied.mirror = mirror;
                applied.side = side;
                applied.shader = shader;
                applied.effect = effect;
                APPLIED.put(view, applied);
                Log.i(TAG, "GPU dewarp on level=" + level
                        + " side=" + side + " " + width + "x" + height);
            } catch (Throwable t) {
                Log.w(TAG, "GPU dewarp apply failed", t);
                clear(view);
            }
        }
    }

    public static void clear(TextureView view) {
        if (view == null || Build.VERSION.SDK_INT < 33) {
            return;
        }
        synchronized (APPLIED) {
            Applied old = APPLIED.remove(view);
            if (old != null) {
                try {
                    view.setRenderEffect(null);
                    Log.i(TAG, "GPU dewarp off");
                } catch (Throwable ignored) {
                }
            }
        }
    }

    /**
     * Return the six affine coefficients (a00,a01,a02,a10,a11,a12) mapping a
     * raw 1280x720 buffer coordinate to a final TextureView pixel coordinate.
     * TextureView first stretches the full buffer to the view bounds, then
     * applies the view-space transform that we also pass to setTransform().
     */
    private static float[] forwardAffine(Matrix viewTransform, int width, int height) {
        float[] p = {0f, 0f, BUFFER_W, 0f, 0f, BUFFER_H};
        for (int i = 0; i < p.length; i += 2) {
            p[i] = p[i] * width / BUFFER_W;
            p[i + 1] = p[i + 1] * height / BUFFER_H;
        }
        Matrix matrix = new Matrix(viewTransform);
        matrix.mapPoints(p);
        float a00 = (p[2] - p[0]) / BUFFER_W;
        float a01 = (p[4] - p[0]) / BUFFER_H;
        float a10 = (p[3] - p[1]) / BUFFER_W;
        float a11 = (p[5] - p[1]) / BUFFER_H;
        return new float[]{a00, a01, p[0], a10, a11, p[1]};
    }
}
