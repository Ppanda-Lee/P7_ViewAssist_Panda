package com.p7.addons;

import android.opengl.EGL14;
import android.opengl.EGLContext;
import android.os.SystemClock;
import static android.opengl.GLES20.*;

/** Each relay Output owns a GL worker and context. Keep only two RGBA8
 * statistics grids there. No readback, CPU video copy or frame queue. */
public final class AdaptiveGles {
    private static final int W=64,H=36;
    private static final ThreadLocal<AdaptiveGles> LOCAL=new ThreadLocal<>();
    private static volatile boolean failed;
    private static volatile long lastPass;
    private final EGLContext context=EGL14.eglGetCurrentContext();
    private final int program, stage, strength, day, grid;
    final int dewarp, night, road, roadRaw;
    private final int[] images=new int[2], framebuffer=new int[1];
    private int previous;
    private long time;
    private float gain;

    private AdaptiveGles(int id) {
        program=id;
        dewarp=glGetUniformLocation(id,"uDewarp");
        night=glGetUniformLocation(id,"uNight");
        road=glGetUniformLocation(id,"uRoad");
        roadRaw=glGetUniformLocation(id,"uRoadRaw");
        stage=glGetUniformLocation(id,"uStage");
        strength=glGetUniformLocation(id,"uQuality");
        day=glGetUniformLocation(id,"uDay");
        grid=glGetUniformLocation(id,"uGrid");
    }

    public static void unavailable() { failed=true; }
    static boolean failed() { return failed; }
    static String status() {
        if(failed) return "GPU 分区处理不可用，已回退兼容模式";
        long t=lastPass;
        return t==0?"等待首次分区处理":"上次分区处理距今 "+((SystemClock.elapsedRealtime()-t)/1000)+" 秒";
    }

    static AdaptiveGles forProgram(int program) {
        AdaptiveGles s=LOCAL.get();
        if(s==null || s.program!=program || !s.context.equals(EGL14.eglGetCurrentContext())) {
            release();
            LOCAL.set(s=new AdaptiveGles(program));
        }
        return s;
    }

    void bind(float amount, float dayAmount) {
        if(grid<0) return; // classic program
        // Different sampler types may never alias the OES camera unit.
        glUniform1i(grid,1);
        glUniform1f(stage,0);
        glUniform1f(strength,0);
        if(day>=0) glUniform1f(day,failed?0:dayAmount);
        gain=failed?0:amount;
        if(gain==0) time=0;
    }

    private void allocate() {
        glGenFramebuffers(1,framebuffer,0);
        glGenTextures(2,images,0);
        if(framebuffer[0]==0 || images[0]==0 || images[1]==0) throw new IllegalStateException();
        for(int image:images) {
            glBindTexture(GL_TEXTURE_2D,image);
            glTexParameteri(GL_TEXTURE_2D,GL_TEXTURE_MIN_FILTER,GL_LINEAR);
            glTexParameteri(GL_TEXTURE_2D,GL_TEXTURE_MAG_FILTER,GL_LINEAR);
            glTexParameteri(GL_TEXTURE_2D,GL_TEXTURE_WRAP_S,GL_CLAMP_TO_EDGE);
            glTexParameteri(GL_TEXTURE_2D,GL_TEXTURE_WRAP_T,GL_CLAMP_TO_EDGE);
            glTexImage2D(GL_TEXTURE_2D,0,GL_RGBA,W,H,0,GL_RGBA,GL_UNSIGNED_BYTE,null);
        }
    }

    // Pinned relay has already bound the OES input, matrix, full-screen strip
    // and EGL surface. Restore that surface and viewport before its draw.
    public static void analyze(int width,int height) {
        AdaptiveGles s=LOCAL.get();
        if(s==null || s.gain<=0 || failed) return;
        try {
            glActiveTexture(GL_TEXTURE1);
            if(s.framebuffer[0]==0) s.allocate();
            glBindFramebuffer(GL_FRAMEBUFFER,s.framebuffer[0]);
            glBindTexture(GL_TEXTURE_2D,s.images[s.previous]);
            int next=1-s.previous;
            glFramebufferTexture2D(GL_FRAMEBUFFER,GL_COLOR_ATTACHMENT0,GL_TEXTURE_2D,s.images[next],0);
            if(glCheckFramebufferStatus(GL_FRAMEBUFFER)!=GL_FRAMEBUFFER_COMPLETE) {
                unavailable();
                return;
            }
            long now=SystemClock.elapsedRealtime();
            glViewport(0,0,W,H);
            glUniform1f(s.stage,s.time!=0 && now-s.time<500?2:1);
            glDrawArrays(GL_TRIANGLE_STRIP,0,4);
            if(glGetError()!=GL_NO_ERROR) {
                unavailable();
                return;
            }
            s.time=lastPass=now;
            s.previous=next;
            glBindTexture(GL_TEXTURE_2D,s.images[next]);
            glUniform1f(s.strength,s.gain);
        } catch(RuntimeException problem) {
            unavailable();
        } finally {
            glBindFramebuffer(GL_FRAMEBUFFER,0);
            glViewport(0,0,width,height);
            glUniform1f(s.stage,0);
            glActiveTexture(GL_TEXTURE0);
        }
    }

    public static void release() {
        AdaptiveGles s=LOCAL.get();
        LOCAL.remove();
        if(s!=null && s.context.equals(EGL14.eglGetCurrentContext())) {
            glDeleteFramebuffers(1,s.framebuffer,0);
            glDeleteTextures(2,s.images,0);
        }
    }
}
