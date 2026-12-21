package com.p7.addons;

import java.util.Arrays;

public final class NightToneChecks {
    private static void check(boolean ok, String label) {
        if (!ok) throw new AssertionError(label);
    }
    private static int gray(int y) { return 0xff000000 | y*0x010101; }

    public static void main(String[] args) {
        check(NightTone.enabled(1,true,true),"locked night");
        check(!NightTone.enabled(0,true,true) && !NightTone.enabled(1,false,true)
                && !NightTone.enabled(1,true,false),"off, day, unlocked");
        for(String key:new String[]{"P","S"}) {
            check(NightTone.useShader(key,true,false,false),"output without dewarp");
            check(!NightTone.useShader(key,true,true,true),"capture is raw");
            check(!NightTone.useShader(key,false,false,true),"off");
        }
        for(String key:new String[]{"CE_EDIT_0","CE_EDIT_1"}) {
            check(NightTone.useShader(key,true,false,true),"live edit");
            check(!NightTone.useShader(key,true,false,false),"raw edit");
        }
        check(!NightTone.useShader("OTHER",true,false,true),"other views");
        int last=-1;
        for(int i=0;i<=255;i++) {
            int c=NightTone.pixel(gray(i),i/255f);
            int out=c&255;
            check(c==gray(out) && out>=last,"neutral and monotonic "+i);
            if(i==0) check(out==0,"black point");
            if(i==20) check(out>45,"shadow lift");
            last=out;
            for(int j=0;j<=255;j++)
                check(Math.abs(NightTone.detail(i/255f,(i-j)/255f))<=.026f,"bounded detail");
        }
        check(last==236,"highlight rolloff");
        check((NightTone.pixel(gray(20),20/255f)&255)>=52,"deep shadow detail");
        for(int v=128;v<=220;v++)
            check((NightTone.pixel(gray(v),v/255f)&255)<=v+5,"lit midtone haze "+v);
        for(int mean=150;mean<=230;mean++) for(int p25:new int[]{20,80,130,150}) {
            BrightnessAlgorithm.Sample scene=new BrightnessAlgorithm.Sample(p25,mean,10,3,235);
            float[] m=BrightnessAlgorithm.colorMatrix(BrightnessAlgorithm.compute(scene,true,0));
            float slope=m[0]+m[1]+m[2];
            check(slope*mean+m[4]<=mean+2.01f && slope*235+m[4]<=248.01f,"bright metering limit");
        }
        check(NightTone.detail(.4f,.01f)==0 && NightTone.detail(.4f,.32f)==0
                && NightTone.detail(.01f,-.06f)==0 && NightTone.detail(.96f,.06f)==0,"detail masks");
        check(NightTone.detail(.4f,.06f)>0 && NightTone.detail(.4f,-.06f)<0,"enhance both edges");
        // A bright patch crosses both old glare thresholds, far from a
        // constant grey patch. Simulate its arrival, persistence and exit.
        int ref=-1;
        for(int lamps:new int[]{0,122,123,244,245,400,400,400,0,0,0,0,0,0,0}) {
            int[] frame=new int[2040];
            Arrays.fill(frame,gray(60));
            Arrays.fill(frame,0,lamps,gray(255));
            NightTone.preview(frame,60);
            int cur=frame[1500]&255;
            if(ref<0) ref=cur;
            check(cur==ref,"distant lamp changed background");
            if(lamps>0) check((frame[0]&255)==236,"lamp limit");
        }
        System.out.println("Stable gray 60 -> "+ref+", white 255 -> "+last);
    }
}
