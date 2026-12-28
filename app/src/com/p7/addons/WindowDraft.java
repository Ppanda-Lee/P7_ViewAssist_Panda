package com.p7.addons;

import android.content.SharedPreferences;
import com.p7.addons.WarningPlacement.Box;

/** One draft transaction for the editor. 0/1 = primary, 2/3 = opposite
 * warning, 4/5 = hazards, 6 = shared primary. Even indices are left. */
final class WindowDraft {
    static final String[] MODES={"左打灯","右打灯","左打灯 ＋ 右侧预警","右打灯 ＋ 左侧预警","双闪"};
    private final Box[] saved=new Box[7];
    private final boolean[] changed=new boolean[7];
    private final ViewProfile[][] crops=new ViewProfile[2][4];
    private final ViewProfile[] main=new ViewProfile[2], warning=new ViewProfile[2];
    private final boolean[] cropChanged=new boolean[2], mainChanged=new boolean[2];
    private final int[] remembered=new int[2];
    private int last=-1;
    private boolean hasShared;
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
            main[i]=ProfileStore.load(p,left);
            warning[i]=ProfileStore.warning(p,left);
            remembered[i]=ProfileStore.remembered(p,left);
            for(int choice=1;choice<=3;choice++) crops[i][choice]=ProfileStore.independent(p,left,choice);
            if(warning[i]!=null) crops[i][choice(i)]=warning[i];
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
    static int sceneForWarning(boolean left) { return left?3:2; }
    boolean independent() { return mixed() && warning[left(1)?0:1]!=null; }
    boolean wide(int slot) { return profile(slot).wide(); }
    boolean followsMain() { return warning[0]==null && warning[1]==null; }
    void followMain(boolean follow) {
        for(int i=0;i<2;i++) {
            if(follow) {
                if(warning[i]!=null) remembered[i]=choice(i);
                choose(i,0);
            } else if(warning[i]==null) {
                int saved=remembered[i];
                choose(i,saved>=1 && saved<=3 ? saved : (main[i].road?1:2));
            }
        }
    }
    int choice(int side) {
        return warning[side]==null?0:warning[side].raw()?3:warning[side].road?1:2;
    }
    void choose(int side,int option) {
        if(option<0 || option>3 || option==choice(side)) return;
        if(option>0 && crops[side][option]==null) {
            int id=ProfileStore.warningMode(option);
            ViewProfile seed=main[side].family()==id?main[side]:ViewProfile.preset(id,side==0);
            crops[side][option]=seed.asCustom();
        }
        warning[side]=crops[side][option];
        cropChanged[side]=modified=true;
    }
    ViewProfile profile(int slot) {
        int side=left(slot)?0:1;
        return slot==1 && independent()?warning[side]:main[side];
    }
    void crop(int slot, ViewProfile value) {
        if(mixed() && slot==1) { warningCrop(value); return; }
        int side=left(slot)?0:1;
        main[side]=value;
        mainChanged[side]=modified=true;
    }
    void warningCrop(ViewProfile value) {
        if(!mixed()) return;
        int side=left(1)?0:1;
        if(value==null && warning[side]==null) return;
        warning[side]=value;
        if(value!=null) crops[side][choice(side)]=value;
        cropChanged[side]=modified=true;
    }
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
    // Keep the geometry transient while touching. Applying avoidance here
    // would move the window away from the pointer or flip the other window.
    private int dragSlot=-1;
    private Box moving,parked,initial;
    void dragTo(int slot,int x,int y,int width) {
        if(dragSlot<0) {
            initial=box(slot);
            parked=count()==2?box(1-slot):null;
            dragSlot=slot;
        }
        if(slot!=dragSlot) return;
        // A smart placement can be smaller than the manual resize minimum.
        // Preserve its size under the finger until the user actually resizes.
        if(width==initial.w && width<440 && mixed() && slot==1) {
            moving=new Box(ViewProfile.clamp(x,bounds.rail,bounds.sw-width),
                    ViewProfile.clamp(y,0,bounds.sh-bounds.rail-initial.h),width,initial.h);
            return;
        }
        ViewProfile v=profile(slot);
        moving=bounds.fit(x,y,width,v.wide(),left(slot),mode==4,false,v.aspect());
    }
    boolean finishDrag(int slot,boolean cancel) {
        if(slot<0 || dragSlot!=slot) return false;
        dragSlot=-1;
        if(!cancel) {
            if(slot==0 && mixed() && !smart && saved[id(1)].x<0) {
                saved[id(1)]=parked;
                changed[id(1)]=true;
            }
            move(slot,moving.x,moving.y,moving.w);
            modified=true;
        }
        moving=parked=initial=null;
        return true;
    }
    void cancelDrag() { finishDrag(dragSlot,true); }
    Box box(int slot) {
        if(dragSlot>=0) return slot==dragSlot?moving:parked;
        Box b=saved[id(slot)];
        boolean isWide=wide(slot);
        if(mixed() && slot==1) return new WarningPlacement(bounds.sw,bounds.sh,box(0),profile(slot),b.w).place(b.x,b.y,smart);
        return bounds.fit(b.x,b.y,b.w,isWide,left(slot),mode==4,false);
    }
    void move(int slot,int x,int y,int width) {
        int id=id(slot);
        saved[id]=bounds.fit(x,y,width,wide(slot),left(slot),mode==4,true,profile(slot).aspect());
        changed[id]=true;
        if(id<2 || id==6) last=id;
    }
    void reset() {
        for(int i=0;i<count();i++) {
            int id=id(i);
            boolean l=left(i), isWide=wide(i);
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
        if(cropChanged[0] || cropChanged[1] || mainChanged[0] || mainChanged[1]) {
            for(int i=0;i<2;i++) if(mainChanged[i]) ProfileStore.putProfile(p,e,i==0,main[i],main[i]);
            for(int i=0;i<2;i++) if(cropChanged[i]) {
                ProfileStore.putIndependent(e,i==0,choice(i),crops[i]);
                e.putInt((i==0?"sub_l":"sub_r")+"_last",choice(i)==0?remembered[i]:choice(i));
            }
            e.putInt(ProfileStore.REVISION,p.getInt(ProfileStore.REVISION,0)+1);
        }
        if(last>=0) e.putInt("fisheye_last_x",saved[last].x).putInt("fisheye_last_y",saved[last].y);
        e.apply();
        java.util.Arrays.fill(cropChanged,false);
        java.util.Arrays.fill(mainChanged,false);
        hasShared=p.contains(key(6)+"x");
        java.util.Arrays.fill(changed,false);
        last=-1;
        modified=false;
    }
}
