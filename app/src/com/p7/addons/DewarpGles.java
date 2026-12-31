package com.p7.addons;

import android.opengl.GLES20;
import android.os.Build;
import android.util.Log;

/**
 * Android 12 (API 32) and older fallback for the fisheye undistortion.
 *
 * <p>Those ROMs do not have RuntimeShader.  The app's existing camera relay
 * already copies the camera through an OpenGL ES external texture, so the
 * same radial inverse-barrel remap can be done by its fragment shader.  This
 * class only publishes per-slot states to the relay shader; the relay itself
 * queries the uniform location and uploads the values on its GL thread.
 */
public final class DewarpGles {

    private static final String TAG = "P7Addons";

    // Coordinates are normalised by the 720px buffer height, top-down.
    private static final float RADIUS = 360f / 720f;
    private static final float CENTER_X_LEFT = 320f / 720f;
    private static final float CENTER_X_RIGHT = 960f / 720f;
    private static final float CENTER_X_DEFAULT = CENTER_X_LEFT;

    // One immutable snapshot for the GL thread: level | P << 2 | S << 4.
    private static volatile int config;
    static final class Lens {
        final int side, strength;
        final RoadLens road;
        final boolean rearFit;
        final SideRow row;
        Lens(boolean left, int strength, RoadLens road, boolean rearFit, SideRow row) {
            this.row=row;
            this.rearFit=rearFit;
            this.side=left?1:2;
            this.strength=strength;
            this.road=road;
        }
    }
    private static volatile Lens primary, secondary;
    private static volatile int heldP,heldS;

    static String holds() { return heldP+" 次 / "+heldS+" 次"; }
    static void resetSlots() {
        primary=secondary=null;
        heldP=heldS=0;
        revision=savedLevel=-1;
        config=0;
    }
    // Called after the host has actually been removed on the main thread.
    public static void hidden(String slot) {
        if("P".equals(slot)) primary=null;
        if("S".equals(slot)) secondary=null;
    }
    // One atomic snapshot keeps fixed and adaptive filtering mutually exclusive.
    private static volatile int lighting;
    static void night(boolean enabled, boolean raw) {
        configureLight(enabled,raw,0,false);
    }
    static void configureLight(boolean fixed,boolean raw,int level,boolean night) {
        lighting=(fixed?4:0)|(raw?8:0)|(night?0:16)|level;
    }
    private static int revision=-1, savedLevel=-1;
    private static Lens leftLens,rightLens,warningLeft,warningRight;

    private static Lens lens(android.content.SharedPreferences prefs,boolean left,int level,boolean warning) {
        ViewProfile p=ProfileStore.forSlot(prefs,left,warning);
        return new Lens(left,p.strength(level),RoadLens.forView(p,left),p.rearFit,ProfileStore.sideRow(prefs));
    }

    private DewarpGles() {
    }

    /**
     * Called on assignment, and from the main service tick.
     * sideP/sideS are the physical LEFT/RIGHT slots; mirroring is handled
     * later by the TextureView transform and does not move the lens centre.
     */
    static void configure(boolean fisheye, int level, String sideP, String sideS,
                          android.content.SharedPreferences prefs,boolean mixed) {
        int rev=prefs.getInt(ProfileStore.REVISION,0);
        if (revision!=rev || level!=savedLevel) {
            leftLens=lens(prefs,true,level,false);
            rightLens=lens(prefs,false,level,false);
            warningLeft=lens(prefs,true,level,true);
            warningRight=lens(prefs,false,level,true);
            revision=rev; savedLevel=level;
        }
        // A failed side read is not a hide event. The TextureView still uses
        // the projection aperture. Sending zero here would expose a raw frame.
        Lens p=primary,s=secondary;
        if(fisheye && level>0 && parseSide(sideP)==0 && p!=null && p.strength>0) {
            sideP=sideName(p.side);
            if(p.row!=leftLens.row) primary=select(sideP,false);
            heldP++;
        } else primary=fisheye ? select(sideP,false) : null;
        if(fisheye && level>0 && parseSide(sideS)==0 && s!=null && s.strength>0) {
            sideS=sideName(s.side);
            if(s.row!=leftLens.row) secondary=select(sideS,mixed);
            heldS++;
        } else secondary=fisheye ? select(sideS,mixed) : null;
        int state = encode(Build.VERSION.SDK_INT, fisheye, level, sideP, sideS);
        if (state != config) {
            config = state;
            Log.i(TAG, "GL dewarp level=" + (state & 3) + " P=" + sideName(slot(state, "P"))
                    + " S=" + sideName(slot(state, "S")));
        }
    }

    private static Lens select(String side,boolean warning) {
        Lens l="LEFT".equalsIgnoreCase(side)?(warning?warningLeft:leftLens):
                "RIGHT".equalsIgnoreCase(side)?(warning?warningRight:rightLens):null;

        return l!=null && (Build.VERSION.SDK_INT<33 || l.road!=null || l.rearFit) ? l : null;
    }

    static int encode(int sdk, boolean fisheye, int level, String sideP, String sideS) {
        int clamped = Math.max(0, Math.min(3, level));
        int p = parseSide(sideP);
        int s = parseSide(sideS);
        return sdk >= 33 || !fisheye || clamped == 0 || (p | s) == 0
                ? 0 : clamped | (p << 2) | (s << 4);
    }

    static int slot(int snapshot, String key) {
        return "P".equals(key) ? ((snapshot >> 2) & 3)
                : ("S".equals(key) ? ((snapshot >> 4) & 3) : 0);
    }

    /**
     * Called by the patched GlCameraRelay DrawTask right after glUseProgram.
     * The values are in 720p-height-normalised units, top-down.
     */
    public static void applyUniforms(int program, String key) {
        AdaptiveGles uniforms=AdaptiveGles.forProgram(program);
        int loc = uniforms.dewarp;
        if (loc < 0) {
            return;
        }
        Lens lens="P".equals(key)?primary:"S".equals(key)?secondary:LivePreview.lens(key);
        // Every output shares the program. Write zero for raw and unrelated
        // targets as well, even when the projection strength itself is zero.
        int state=lighting;
        boolean eligible=NightTone.useShader(key,true,(state&8)!=0,lens!=null);
        int level=eligible && !AdaptiveGles.failed()?state&3:0;
        boolean daylight=(state&16)!=0;
        uniforms.bind(level==0?0:AdaptiveTone.gain(level),
                level==0 || !daylight ? 0f : AdaptiveTone.dayGain(level));
        int night=uniforms.night;
        if(night>=0) GLES20.glUniform1f(night,
                eligible && level==0 && (state&4)!=0?1f:0f);
        float centerY=(lens==null?SideRow.LOWER:lens.row).center/(float)SideView.FRAME_H;
        if (lens==null || lens.strength<=0) {
            GLES20.glUniform4f(loc, CENTER_X_DEFAULT, centerY, RADIUS, 0f);
            return;
        }
        float centerX = lens.side == 1 ? CENTER_X_LEFT : CENTER_X_RIGHT;
        if (lens.road!=null) {
            int basis=uniforms.road;
            RoadLens r=lens.road;
            GLES20.glUniform4f(uniforms.roadRaw,
                    r.rawX/720f,r.rawY/720f,r.rc/720f,r.rs/720f);
            GLES20.glUniformMatrix3fv(basis,1,false,lens.road.rays,0);
            GLES20.glUniform4f(loc,centerX,centerY,RoadLens.APERTURE/720f,lens.strength/240f);
        } else {
            // Radial and road projections are mutually exclusive. Reset this
            // shared uniform for every radial draw, including legacy crops.
            GLES20.glUniform4f(uniforms.roadRaw,lens.rearFit?ViewProfile.REAR_X:0f,
                    lens.rearFit?ViewProfile.REAR_Y:0f,0f,0f);
            GLES20.glUniform4f(loc,centerX,centerY,RADIUS,-lens.strength/1000f);
        }
    }

    private static int parseSide(String side) {
        if ("LEFT".equalsIgnoreCase(side)) {
            return 1;
        }
        if ("RIGHT".equalsIgnoreCase(side)) {
            return 2;
        }
        return 0;
    }

    private static String sideName(int side) {
        return side == 1 ? "LEFT" : (side == 2 ? "RIGHT" : "?");
    }
}
