package com.p7.addons;

import java.util.Arrays;

/** Swap rows at the camera, then require the original view at every sampled location. */
public final class SideRowChecks {
    static void check(boolean ok,String label) { if(!ok) throw new AssertionError(label); }

    static int[] swap(int[] src) {
        int[] out=new int[src.length];
        int half=src.length/2;
        System.arraycopy(src,0,out,half,half);
        System.arraycopy(src,half,out,0,half);
        return out;
    }
    static void exercise(int[] frame) {
        int[] flipped=swap(frame);
        for(boolean left:new boolean[]{true,false}){
            for(int preset:new int[]{0,1,ViewProfile.ROAD,ViewProfile.REAR,ViewProfile.RAW}){
                ViewProfile p=preset==ViewProfile.RAW?ViewProfile.raw(0,625):ViewProfile.preset(preset,left);
                for(int level:new int[]{0,1,3}){
                    int strength=p.strength(level);
                    int w=826,h=(int)Math.round(w/p.aspect());
                    SideView old=new SideView(p.forDisplay(strength),left,w,h);
                    SideView top=new SideView(p.forDisplay(strength),left,w,h,SideRow.UPPER);
                    check(old.cx==top.cx && Math.abs(old.cy-top.cy-360)<.0001,"lens shift");
                    for(boolean mirror:new boolean[]{true,false}){
                        float[] a=old.matrix(mirror),b=top.matrix(mirror);
                        for(int i:new int[]{0,3}){
                            check(a[i]==b[i] && a[i+1]==b[i+1],"scale and angle");
                            check(Math.abs(b[i+2]-a[i+2]-a[i+1]*h/2)<.001,"display shift");
                        }
                        for(int j=0;j<=30;j++)for(int i=0;i<=50;i++){
                            double x=i/50.,y=j/30.;
                            int c=old.sample(frame,left,mirror,strength,x,y);
                            check(c==top.sample(flipped,left,mirror,strength,x,y),"wrong row or side");
                        }
                    }
                }
            }
            int[] bottom=AdaptiveTone.preview(frame,left,3,SideRow.LOWER);
            int[] upper=AdaptiveTone.preview(frame,left,3,SideRow.UPPER);
            check(bottom!=upper && upper[SideRow.LOWER.offset(left)]==frame[SideRow.LOWER.offset(left)],"other row unchanged");
            check(Arrays.equals(bottom,swap(AdaptiveTone.preview(flipped,left,3,SideRow.UPPER))),"isolated tone");
        }
    }

    public static void main(String[] args) {
        int[] data=new int[1280*720];
        for(int i=0;i<data.length;i++) data[i]=0xff000000 | (i*197121&0xffffff);
        exercise(data);
        System.out.println("PASS side row geometry, mirror, correction and tone processing");
    }
}