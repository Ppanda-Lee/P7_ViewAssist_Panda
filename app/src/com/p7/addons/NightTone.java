package com.p7.addons;

/** Fixed night response, independent of scene statistics and previous frames.
 * The live equivalent is in the relay fragment shader in PatchOverlay. */
final class NightTone {
    private NightTone() {}

    static boolean enabled(int mode, boolean night, boolean locked) {
        return mode > 0 && night && locked;
    }

    static boolean useShader(String key, boolean enabled, boolean raw, boolean preview) {
        if (!enabled) return false;
        if ("P".equals(key) || "S".equals(key)) return !raw;
        return preview && ("CE_EDIT_0".equals(key) || "CE_EDIT_1".equals(key)
                || key!=null && (key.startsWith("CE_EDIT_0_") || key.startsWith("CE_EDIT_1_")));
    }

    static float tone(float y) {
        float t=1f-y;
        // Keep the deep-shadow lift, taper it before lit asphalt and light
        // bodywork. Local only: a lamp cannot move the rest of the curve.
        return y + .50f*y*t*t/((.155f+y)*(1f+10f*y*y)) - .075f*y*y*y;
    }

    private static float smooth(float lo,float hi,float value) {
        float s=Math.max(0f,Math.min(1f,(value-lo)/(hi-lo)));
        return s*s*(3f-2f*s);
    }

    static float detail(float y,float delta) {
        float d=Math.abs(delta);
        float edge=smooth(.014f,.055f,d)*(1f-smooth(.105f,.28f,d));
        float mid=smooth(.035f,.17f,y)*(1f-smooth(.68f,.94f,y));
        return mid*Math.max(-.026f,Math.min(.026f,.42f*delta*edge));
    }

    static float luma(int pixel) {
        return (.299f*((pixel>>16)&255)+.587f*((pixel>>8)&255)+.114f*(pixel&255))/255f;
    }

    private static int channel(int c,float y,float out,float saturation) {
        return Math.max(0,Math.min(255,Math.round(out*255f+((c&255)-y*255f)*saturation)));
    }

    static int pixel(int c,float mean) {
        float y=luma(c), out=tone(y)+detail(y,y-mean);
        float sat=.86f+.22f*smooth(.035f,.23f,y);
        return (c&0xff000000) | channel(c>>16,y,out,sat)<<16 |
                channel(c>>8,y,out,sat)<<8 | channel(c,y,out,sat);
    }

    // Parked still only. Four neighbours in the displayed crop approximate
    // the live filter's four taps in the unprojected camera quadrant.
    static void preview(int[] pixels,int w) {
        int[] src=pixels.clone();
        for(int i=0;i<src.length;i++) {
            int x=i%w;
            float avg=(luma(src[x==0?i:i-1])+luma(src[x==w-1?i:i+1])+
                    luma(src[i<w?i:i-w])+luma(src[i+w>=src.length?i:i+w]))*.25f;
            pixels[i]=pixel(src[i],avg);
        }
    }
}
