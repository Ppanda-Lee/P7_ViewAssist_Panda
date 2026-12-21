package com.p7.addons;

/**
 * Pure-Java port of the "画面提亮 / 智能" algorithm from the 820A
 * com.xiaopeng.p7turn OverlayService.
 *
 * <p>Extracted from (jadx source):
 * <ul>
 *   <li>{@code OverlayService.applyBright(int, int, int)} (line ~3396)</li>
 *   <li>{@code OverlayService.applyBright()} (line ~1357)</li>
 *   <li>{@code OverlayService.applyMatrix(float, float)} (line ~1378)</li>
 *   <li>{@code OverlayService.updateGlare(int)} (line ~3125)</li>
 *   <li>{@code OverlayService$RunnableC0044x.run()} sampling (line ~1210)</li>
 *   <li>{@code OverlayService$RunnableC0043w.run()} fade (line ~1180)</li>
 * </ul>
 *
 * <p>This class contains only the math. Sampling a TextureView and applying a
 * Paint lives in {@link BrightnessController}. Keeping the math free of Android
 * imports makes it easy to test and reuse in another renderer.
 */
public final class BrightnessAlgorithm {

    /** Setting value 0 = 关, 1 = 智能 (same as the 820A preference "bright"). */
    static final String DAY_LEVEL = "daylight_strength";
    static final String NIGHT_LOCK = "night_stable_meter";
    static int dayLevel(int n) { return n >= 1 && n <= 3 ? n : 2; }
    public static final int MODE_OFF = 0;
    public static final int MODE_SMART = 1;

    /** Same fallback values the original used before the first frame sample. */
    public static final Sample DEFAULT_SAMPLE = new Sample(60, 90, 0, 0);

    private BrightnessAlgorithm() {
    }

    /** Histogram-derived values used by the brightness curve. */
    public static final class Sample {
        public final int p25;         // approximate 25th percentile luminance (0..255)
        public final int mean;        // average luminance (0..255)
        public final int darkPercent; // percentage of sampled pixels below 40
        public final int highPercent; // percentage of sampled pixels >= 210
        public final int p99; // day P99, night trimmed bright-tail estimate

        public Sample(int p25, int mean, int darkPercent, int highPercent) {
            this(p25, mean, darkPercent, highPercent, 0);
        }

        public Sample(int p25, int mean, int darkPercent, int highPercent, int p99) {
            this.p99 = p99;
            this.p25 = p25;
            this.mean = mean;
            this.darkPercent = darkPercent;
            this.highPercent = highPercent;
        }

        @Override
        public String toString() {
            return "p25=" + p25 + " mean=" + mean
                    + " dark=" + darkPercent + "% high=" + highPercent + "%";
        }
    }

    /** Target gain/lift pair; gain multiplies RGB and lift adds an offset. */
    public static final class GainLift {
        public final float gain;
        public final float lift;

        public GainLift(float gain, float lift) {
            this.gain = gain;
            this.lift = lift;
        }

        @Override
        public String toString() {
            return "gain=" + gain + " lift=" + lift;
        }
    }

    /**
     * Convert a 256-bin luminance histogram into p25, mean, dark-percent and
     * high-percent values. Mirrors the original sampling loop (sample every 2
     * pixels of a 120x68 bitmap).
     *
     * @param histogram 256 bins of luminance counts
     * @param count     total number of sampled pixels
     */
    public static Sample analyze(int[] histogram, int count) {
        return analyze(histogram, count, false);
    }

    static Sample analyze(int[] histogram, int count, boolean night) {
        if (histogram == null || histogram.length < 256 || count <= 0) {
            return DEFAULT_SAMPLE;
        }

        long sum = 0L;
        for (int i = 0; i < 256; i++) {
            sum += (long) i * histogram[i];
        }
        int mean = (int) (sum / count);

        int threshold = Math.max(1, count / 4);
        int p25 = 0;
        int cumulative = 0;
        for (int i = 0; i < 256; i++) {
            cumulative += histogram[i];
            if (cumulative >= threshold) {
                p25 = i;
                break;
            }
        }

        int dark = 0;
        for (int i = 0; i < 40; i++) {
            dark += histogram[i];
        }
        int darkPercent = (dark * 100) / count;

        int high = 0;
        for (int i = 210; i < 256; i++) {
            high += histogram[i];
        }
        int highPercent = (high * 100) / count;

        int p99 = 255, tail = histogram[255];
        while (p99 > 0 && tail <= count / 100) tail += histogram[--p99];
        // At night average ranks around P99. A single lamp crossing rank 21
        // must not switch the entire image between two widely spaced bins.
        if (night && count >= 100) {
            int skip = count / 200, end = count * 2 / 100;
            int seen = 0, total = 0;
            for (int i = 255; i >= 0 && seen < end; i--) {
                int next = Math.min(end, seen + histogram[i]);
                total += i * Math.max(0, next - Math.max(skip, seen));
                seen = next;
            }
            p99 = total / (end - skip);
        }
        return new Sample(p25, mean, darkPercent, highPercent, p99);
    }

    // Latch the scene, not the camera exposure. Three matching samples are
    // needed to move a channel. Broad glare still takes effect immediately.
    static final class NightMeter {
        private Sample previous;
        private final Channel dark=new Channel(5,8), mean=new Channel(8,12), peak=new Channel(6,12,28);
        private boolean locked=true;
        private static final class Channel {
            final int band,step,rise;
            int value,run;
            Channel(int band,int step){this(band,step,step);}
            Channel(int band,int step,int rise){this.band=band;this.step=step;this.rise=rise;}
            int init(int v){run=0;return value=v;}
            int next(int v) {
                int delta=v-value;
                int sign=Math.abs(delta)<band?0:Integer.signum(delta);
                run=sign==0?0:sign* Math.min(3,(run*sign>0?Math.abs(run):0)+1);
                if(Math.abs(run)==3) value+=sign*Math.min(sign>0?rise:step,Math.abs(delta));
                return value;
            }
        }
        void setLocked(boolean enabled) {
            if(locked!=enabled){locked=enabled;reset();}
        }
        void reset() { previous = null; }
        Sample update(Sample current) {
            Sample last = previous;
            previous = current;
            if (last == null) {
                dark.init(current.p25);mean.init(current.mean);peak.init(current.p99);
                return current;
            }
            if(locked) {
                boolean glare=current.highPercent>=6;
                return new Sample(dark.next(current.p25),mean.next(current.mean),
                        current.darkPercent,current.highPercent,
                        glare && current.p99>peak.value?peak.init(current.p99):peak.next(current.p99));
            }
            // Attack highlights immediately, release only after two dim samples.
            return new Sample((last.p25 + current.p25) / 2, (last.mean + current.mean) / 2,
                    current.darkPercent, current.highPercent, Math.max(last.p99,current.p99));
        }
    }

    /** Glare attenuation applied only to the strong (night/dark) curve. */
    public static float glareFactor(int glareLevel) {
        if (glareLevel >= 2) {
            return 0.78f;
        }
        if (glareLevel == 1) {
            return 0.88f;
        }
        return 1.0f;
    }

    /**
     * Highlight protection for the daytime curve.
     *
     * <p>The original 820A algorithm only attenuated the strong night/dark
     * curve when the frame had many near-white pixels. In direct sunlight the
     * daytime curve therefore still added gain to highlights that were already
     * close to clipping. Use a milder, separate attenuation so sunlit scenes
     * settle without a washed-out transient.
     */
    public static float dayGlareFactor(int glareLevel) {
        if (glareLevel >= 2) {
            return 0.90f;
        }
        if (glareLevel == 1) {
            return 0.94f;
        }
        return 1.0f;
    }

    /**
     * Compute the target gain/lift. The original splits into a stronger
     * "night/dark" curve and a moderate daytime curve:
     *
     * <pre>
     * strong = night ? !(mean >= 190 &amp;&amp; p25 >= 150) : mean <= 40
     * </pre>
     *
     * Daytime shadows also need lift when sky raises the average luminance.
     */
    public static GainLift compute(Sample sample, boolean nightMode, int glareLevel) {
        return compute(sample,nightMode,glareLevel,2);
    }

    public static GainLift compute(Sample sample, boolean nightMode, int glareLevel, int level) {
        Sample s = sample != null ? sample : DEFAULT_SAMPLE;
        boolean strong = nightMode
                ? !(s.mean >= 190 && s.p25 >= 150)
                : s.mean <= 40;

        float gain;
        float lift;
        if (strong) {
            if (nightMode) {
                // The 8295P night stream is darker than the 820A stream the
                // original gain=1.75/lift=22 curve was tuned for.  A lower
                // slope plus a higher lift keeps the useful shadow lift while
                // stopping headlights / streetlights from clipping.  Solve in
                // luminance space: out = (1.1 * gain) * in + (1.1 * lift - 12.8).
                if (s.p25 <= 25) {
                    gain = 1.30f;
                    lift = 34.0f;
                } else if (s.p25 <= 90) {
                    float t = (s.p25 - 25) / 65.0f;
                    gain = 1.30f;
                    lift = 34.0f - (22.0f * t);
                } else if (s.p25 <= 165) {
                    float t = (s.p25 - 90) / 75.0f;
                    gain = 1.30f - (0.24f * t);
                    lift = 12.0f - (10.0f * t);
                } else {
                    gain = 1.04f;
                    lift = 0.0f;
                }
            } else {
                // Keep the original 820A curve for a very dark daytime frame.
                if (s.p25 <= 25) {
                    gain = 1.75f;
                    lift = 22.0f;
                } else if (s.p25 <= 90) {
                    float t = (s.p25 - 25) / 65.0f;
                    gain = 1.75f - (0.45f * t);
                    lift = 22.0f - (13.0f * t);
                } else if (s.p25 <= 165) {
                    float t = (s.p25 - 90) / 75.0f;
                    gain = 1.3f - (0.24f * t);
                    lift = 9.0f - (7.0f * t);
                } else {
                    gain = 1.04f;
                    lift = 0.0f;
                }
            }
            gain *= glareFactor(glareLevel);
        } else {
            if (s.mean >= 150) {
                gain = 1.03f;
                lift = 0.0f;
            } else if (s.mean >= 90) {
                gain = 1.07f;
                lift = 2.0f;
            } else {
                gain = 1.12f;
                lift = 5.0f;
            }
            gain *= dayGlareFactor(glareLevel);
            if (!nightMode) {
                // The final contrast matrix subtracts 12.8. Raise its intercept
                // in dim daylight, tapering to the old curve in bright scenes.
                float shade = Math.min(1f, Math.max(0f, (130f - s.p25) / 65f));
                float daylight = Math.min(1f, Math.max(0f, (175f - s.mean) / 45f));
                float weight = shade * daylight;
                float cloudyLift = dayLevel(level) == 1 ? 22f : dayLevel(level) == 3 ? 39f : 31f;
                lift += weight * (cloudyLift - lift);
                gain += weight * (1f - gain);
            }
        }
        if (!nightMode && s.p99 > 0) {
            float offset = 1.1f * lift - 12.8f;
            float ceiling = Math.max(248f, s.p99);
            gain = Math.min(gain, (ceiling - offset) / (1.1f * s.p99));
        }
        if (nightMode) {
            // A dark body panel can keep P25 low even under bright canopy
            // lights. Limit the boost at the measured mean, in output space.
            float lit = Math.min(1f, Math.max(0f, (s.mean-50f)/100f));
            lit *= lit*(3f-2f*lit);
            float offset = 1.1f*lift-12.8f;
            if (offset>0f) {
                offset *= 1f-.75f*lit;
                lift = (offset+12.8f)/1.1f;
            }
            if (s.mean>50) {
                float headroom = 48f-46f*lit;
                gain = Math.min(gain,(s.mean+headroom-offset)/(1.1f*s.mean));
            }
        }
        if (nightMode && s.p99 > 0) {
            // Ceiling for neutral highlights AFTER the contrast matrix. Keep
            // the shadow offset, but don't amplify near-white lights to white.
            float offset = 1.1f * lift - 12.8f;
            float limit = (248f - offset) / (1.1f * s.p99);
            gain = Math.min(gain, Math.max(0.78f, limit));
        }
        return new GainLift(gain, lift);
    }

    // Approximation for a parked still: same luma curve and color matrix,
    // without real-time hysteresis or the startup fade.
    static void preview(int[] pixels, boolean night, int level) {
        int[] histogram = new int[256];
        for (int pixel : pixels) {
            int luma = (int)(((pixel>>16)&255)*.299f + ((pixel>>8)&255)*.587f + (pixel&255)*.114f);
            histogram[Math.min(255,luma)]++;
        }
        Sample s = analyze(histogram,pixels.length,night);
        if (s.mean <= 3 && s.p25 <= 1) return;
        int glare = s.highPercent >= 12 ? 2 : s.highPercent >= 6 ? 1 : 0;
        float[] m = colorMatrix(compute(s,night,glare,level));
        for (int i=0;i<pixels.length;i++) {
            int c=pixels[i], r=(c>>16)&255, g=(c>>8)&255, b=c&255;
            pixels[i]=(c&0xff000000) | channel(m,0,r,g,b)<<16 | channel(m,5,r,g,b)<<8 | channel(m,10,r,g,b);
        }
    }

    private static int channel(float[] m,int j,int r,int g,int b) {
        return Math.min(255,Math.max(0,Math.round(m[j]*r+m[j+1]*g+m[j+2]*b+m[j+4])));
    }

    /**
     * Same 4x5 ColorMatrix as the 820A app. Applied through a
     * ColorMatrixColorFilter on a TextureView layer paint.
     */
    public static float[] colorMatrix(GainLift gl) {
        if (gl == null) {
            gl = new GainLift(1.0f, 0.0f);
        }
        float f3 = gl.gain * 1.1f;
        float f4 = ((gl.lift - 128.0f) * 1.1f) + 128.0f;
        float f5 = (-0.10009998f) * f3;
        float f6 = (-0.010080002f) * f3;
        float f7 = (-0.029819995f) * f3;
        return new float[]{
                1.1101799f * f3, f5, f6, 0.0f, f4,
                f7, 1.0399f * f3, f6, 0.0f, f4,
                f7, f5, 1.12992f * f3, 0.0f, f4,
                0.0f, 0.0f, 0.0f, 1.0f, 0.0f
        };
    }
}
