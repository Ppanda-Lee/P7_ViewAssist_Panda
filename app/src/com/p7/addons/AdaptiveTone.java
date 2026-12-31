package com.p7.addons;

/** Single-frame reference for the editor. Only the live shader filters
 * statistics over time. Camera frames never pass through this code live. */
final class AdaptiveTone {
    static final String LEGACY="ce_legacy_light", LEVEL="ce_smart_strength";
    static int level(int n) { return n<1 || n>3 ? 2 : n; }
    static String label(int n) { return n==1?"自然":n==3?"增强":"标准"; }
    static float gain(int n) { return n==1?.70f:n==3?1.23f:1f; }
    // Ce2.1.8: only the daytime 增强 level gets a separate mid-tone lift.
    // It is deliberately independent of the existing highlight shoulder:
    // the shoulder stays active, and the new lift fades out before highlights.
    static float dayGain(int n) { return n==3?.05f:0f; }
    static int selected(int mode,boolean classic,int value) {
        return mode<=0 || classic?0:level(value);
    }

    private static float smooth(float a,float b,float x) {
        float s=Math.max(0,Math.min(1,(x-a)/(b-a)));
        return s*s*(3-2*s);
    }
    static float tone(float y,float mean,float peak,float gain,float dayGain) {
        float shade=1-.84f*smooth(.04f,.49f,mean);
        float lamp=smooth(.63f,.97f,peak), t=1-y;
        float base=y+gain*(.49f*shade*y*t*t*t/(.155f+y)-(.045f+.065f*lamp)*y*y*y);
        float day=smooth(.17f,.35f,mean);
        float mid=smooth(.05f,.22f,y)*(1-smooth(.68f,.94f,y));
        return base+dayGain*day*mid;
    }
    private static float interpolate(float[] data,int i,float fx,float fy) {
        int j=i%32==31?i:i+1;
        int dy=i>=32*17?0:32;
        return (1-fy)*(data[i]*(1-fx)+data[j]*fx)+fy*(data[i+dy]*(1-fx)+data[j+dy]*fx);
    }
    private static int channel(int c,int a,int b,int d,int e,int shift,float mix,float sat,float base) {
        int orig=(c>>shift)&255;
        float avg=(((a>>shift)&255)+((b>>shift)&255)+((d>>shift)&255)+((e>>shift)&255))*.25f;
        return Math.min(255,Math.max(0,Math.round(base+(orig+(avg-orig)*mix)*sat)))<<shift;
    }
    static int[] preview(int[] raw,boolean left,int level) {
        return preview(raw,left,level,SideRow.LOWER);
    }
    static int[] preview(int[] raw,boolean left,int level,SideRow sideRow) {
        if(raw==null || raw.length!=1280*720 || level<=0) return raw;
        int[] out=raw.clone();
        float gain=gain(level);
        float dayGain=dayGain(level);
        int start=sideRow.offset(left);
        float[] means=new float[32*18], peaks=new float[32*18];
        for(int i=0;i<means.length;i++) {
            int base=start+(i%32)*20+(i/32)*20*1280;
            float sum=0,peak=0;
            for(int y=2;y<20;y+=5) for(int x=2;x<20;x+=5) {
                float l=NightTone.luma(raw[base+y*1280+x]);
                sum+=l;
                peak=Math.max(peak,l);
            }
            means[i]=Math.round(sum*255/16)/255f;
            peaks[i]=Math.round(peak*255)/255f;
        }
        for(int row=0;row<360;row++) for(int x=0;x<640;x++) {
            int i=start+row*1280+x;
            float gx=Math.max(0,(x-9.5f)/20),gy=Math.max(0,(row-9.5f)/20);
            int cell=(int)gy*32+(int)gx;
            float mean=interpolate(means,cell,gx-(int)gx,gy-(int)gy);
            float peak=interpolate(peaks,cell,gx-(int)gx,gy-(int)gy);
            int c=raw[i],a=c,b=c,d=c,e=c;
            float y=NightTone.luma(c),mix=0,detail=0;
            if(x>=2 && x<638 && row>=2 && row<358 && y<.94f) {
                a=raw[i-1]; b=raw[i+1]; d=raw[i-1280]; e=raw[i+1280];
                float diff=y-.25f*(NightTone.luma(a)+NightTone.luma(b)+NightTone.luma(d)+NightTone.luma(e));
                mix=.32f*(1-smooth(.06f,.18f,y))*(1-smooth(.012f,.045f,Math.abs(diff)));
                y-=mix*diff;
                detail=NightTone.detail(y,diff);
            }
            float sat=.86f+.20f*smooth(.035f,.23f,y);
            float base=(tone(y,mean,peak,gain,dayGain)+detail-y*sat)*255;
            out[i]=(c&0xff000000)|channel(c,a,b,d,e,16,mix,sat,base)
                    |channel(c,a,b,d,e,8,mix,sat,base)|channel(c,a,b,d,e,0,mix,sat,base);
        }
        return out;
    }
}
