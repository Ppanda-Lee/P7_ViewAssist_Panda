package com.p7.addons;

import android.content.SharedPreferences;
import com.p7.addons.WarningPlacement.Box;

/** One draft transaction for the editor. 0/1 = primary, 2/3 = opposite
 * warning, 4/5 = hazards, 6 = shared primary. Even indices are left. */
final class WindowDraft {
    static final String[] MODES={"左主窗","右主窗","左灯＋右预警","右灯＋左预警","双闪"};
    private final Box[] saved=new Box[7];
    private final boolean[] changed=new boolean[7];
    private final boolean[] wide=new boolean[2];
    private int last=-1;
    private final boolean hasShared;
    final WindowBounds bounds;
    boolean smart,sync,modified;
    int mode;
    WindowDraft(SharedPreferences p,int w,int h) {
        bounds=new WindowBounds(w,h);
        sync=p.getBoolean(SideView.SYNC,false);
        hasShared=p.contains(key(6)+"x");
        smart=p.getBoolean(WarningPlacement.SMART,false);
        for(int i=0;i<2;i++) {
            boolean left=i==0;
            wide[i]=ProfileStore.load(p,left).wide();
            saved[i]=BranchFisheyeHook.primaryPosition(p,w,h,left,false);
            saved[i+4]=BranchFisheyeHook.dualPosition(p,w,h,left);
            String k=key(i+2);
            saved[i+2]=new Box(p.getInt(k+"x",-1),p.getInt(k+"y",-1),p.getInt(k+"w",0),0);
        }
        saved[6]=BranchFisheyeHook.primaryPosition(p,w,h,true,true);
    }
    private static String key(int i) {
        return i==2||i==3 ? WarningPlacement.key(i==2) : SideView.position(i==6,i==4||i==5,i%2==0);
    }
    boolean mixed() { return mode==2||mode==3; }
    void toggleSync() {
        if(!sync) {
            int source=mode==4?0:mode%2;
            if(!hasShared && !changed[6]) {
                saved[6]=saved[source];
                changed[6]=true;
            }
        }
        sync=!sync;
    }
    int count() { return mode<2?1:2; }
    // The handle and its hit area scale with the layout map, never the
    // camera texture. Only a one-finger drag on the right edge resizes.
    static float grip(Box b,float ratio) {
        return Math.min(Math.min(b.w*.19f,b.h*.24f),Math.max(38f,26f/ratio));
    }
    static boolean onGrip(Box b,float ratio,float x,float y) {
        float radius=grip(b,ratio);
        return x>=b.w-2.4f*radius && x<=b.w && Math.abs(y-b.h*.5f)<=radius*1.22f;
    }
    void resize(int slot, Box origin, float delta) {
        int width=Math.max(1,Math.round(origin.w+delta));
        move(slot,origin.x,origin.y,width);
    }
    boolean left(int slot) { return ((mode+slot)&1)==0; }
    int id(int slot) {
        int side=left(slot)?0:1;
        return mode==4?4+side:slot==1?2+side:sync?6:side;
    }
    String title(int slot) {
        return (left(slot)?"左":"右")+(mode==4?"双闪":slot==1?"预警副窗":"打灯主窗");
    }
    Box box(int slot) {
        Box b=saved[id(slot)];
        boolean isWide=wide[left(slot)?0:1];
        if(mixed() && slot==1) return new WarningPlacement(bounds.sw,bounds.sh,box(0),isWide,b.w).place(b.x,b.y,smart);
        return bounds.fit(b.x,b.y,b.w,isWide,left(slot),mode==4,false);
    }
    void move(int slot,int x,int y,int width) {
        int id=id(slot);
        saved[id]=bounds.fit(x,y,width,wide[left(slot)?0:1],left(slot),mode==4,true);
        changed[id]=true;
        if(id<2 || id==6) last=id;
    }
    void reset() {
        for(int i=0;i<count();i++) {
            int id=id(i);
            boolean l=left(i), isWide=wide[l?0:1];
            int w=bounds.width(0,isWide,mode==4);
            saved[id]=mixed() && i==1 ? new Box(-1,-1,w,0) :
                    bounds.fit(l||id==6?SideView.MARGIN:bounds.sw-SideView.MARGIN-w,SideView.TOP,w,isWide,l,mode==4,false);
            changed[id]=true;
            if(id<2 || id==6) last=id;
        }
    }
    boolean conflict() {
        return mixed() && WarningPlacement.overlaps(box(0),box(1));
    }
    int conflictMode(){
        int old=mode;
        try {
            for(mode=2;mode<=3;mode++) if(conflict()) return mode;
            return -1;
        } finally { mode=old; }
    }
    void save(SharedPreferences p) {
        SharedPreferences.Editor e=p.edit().putBoolean(WarningPlacement.SMART,smart)
                .putBoolean(SideView.SYNC,sync);
        for(int i=0;i<saved.length;i++) if(changed[i]) {
            String k=key(i); Box b=saved[i];
            if(b.x<0) e.remove(k+"x").remove(k+"y");
            else e.putInt(k+"x",b.x).putInt(k+"y",b.y);
            e.putInt(k+"w",b.w);
        }
        if(last>=0) e.putInt("fisheye_last_x",saved[last].x).putInt("fisheye_last_y",saved[last].y);
        e.apply();
    }
}
