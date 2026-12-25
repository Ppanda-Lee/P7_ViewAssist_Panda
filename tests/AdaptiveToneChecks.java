package com.p7.addons;
import java.util.Arrays;

public class AdaptiveToneChecks {
    private static void check(boolean ok,String msg) { if(!ok)throw new AssertionError(msg); }
    private static int gray(int n) { return 0xff000000 | n*0x010101; }
    public static void main(String[] args) {
        check(AdaptiveTone.selected(0,false,2)==0 && AdaptiveTone.selected(1,true,3)==0,"off or compatibility");
        check(AdaptiveTone.selected(1,false,0)==2,"default standard");
        for(int l=1;l<=3;l++) {
            float gain=AdaptiveTone.gain(l);
            float dayGain=AdaptiveTone.dayGain(l);
            for(int a=0;a<=10;a++) for(int b=a;b<=10;b++) {
                float prev=-1;
                for(int n=0;n<=255;n++) {
                    float y=n/255f;
                    float v=AdaptiveTone.tone(y,a*.1f,b*.1f,gain,dayGain);
                    check(v>=0 && v<=1 && v>prev,"tone reversal");
                    prev=v;
                }
            }
            float prev=-1;
            for(int n=0;n<=255;n++) {
                    float y=n/255f,v=AdaptiveTone.tone(y,y,y,gain,dayGain);
                check(v>prev,"flat gradient "+n);
                prev=v;
            }
            check(AdaptiveTone.tone(.1f,.1f,.15f,gain,dayGain)>.1f,"shadow");
            check(AdaptiveTone.tone(.9f,.6f,.99f,gain,dayGain)<.9f,"lamp");
        }
        float base=AdaptiveTone.tone(.5f,.45f,.95f,AdaptiveTone.gain(2),0);
        float bright=AdaptiveTone.tone(.5f,.45f,.95f,AdaptiveTone.gain(3),AdaptiveTone.dayGain(3));
        check(bright-base>.035f,"daytime enhanced midtone must not be subtle");
        check(AdaptiveTone.dayGain(1)==0 && AdaptiveTone.dayGain(2)==0,"only enhanced level");
        check(AdaptiveTone.tone(.9f,.45f,.95f,AdaptiveTone.gain(3),AdaptiveTone.dayGain(3))<.9f,
                "daytime highlight protection");
        int[] raw=new int[1280*720];
        Arrays.fill(raw,gray(22));
        int[] baseline=AdaptiveTone.preview(raw,true,2);
        check(AdaptiveTone.preview(raw,true,0)==raw,"passthrough");
        for(int y=0;y<720;y++) Arrays.fill(raw,y*1280+(y<360?0:640),(y+1)*1280,gray(255));
        int[] left=AdaptiveTone.preview(raw,true,2);
        for(int i=0;i<raw.length;i++)
            check(left[i]==(i<1280*360 || i%1280>=640?raw[i]:baseline[i]),"quadrant bleed");
        for(int y=400;y<500;y++) Arrays.fill(raw,y*1280+80,y*1280+180,gray(255));
        int[] lit=AdaptiveTone.preview(raw,true,2);
        check(lit[450*1280+340]==baseline[450*1280+340],"remote lamp");
        check((lit[450*1280+130]&255)<240 && raw[450*1280+130]==gray(255),"clipping or modified source");
        check((AdaptiveTone.preview(raw,false,2)[510*1280+880]&255)<240,"right camera");
        System.out.println("AdaptiveToneChecks passed");
    }
}
