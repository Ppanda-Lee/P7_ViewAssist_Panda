package com.p7.addons;

import android.content.SharedPreferences;
import com.p7.addons.WarningPlacement.Box;
import java.lang.reflect.Proxy;
import java.util.HashMap;
import java.util.Map;

public final class EditorChecks {
    private static void check(boolean ok,String why) { if(!ok)throw new AssertionError(why); }
    private static SharedPreferences preferences() {
        Map<String,Object> data=new HashMap<>();
        ClassLoader loader=EditorChecks.class.getClassLoader();
        return (SharedPreferences)Proxy.newProxyInstance(loader,new Class[]{SharedPreferences.class},(p,m,a)->{
            String op=m.getName();
            if(op.equals("edit")) return Proxy.newProxyInstance(loader,new Class[]{SharedPreferences.Editor.class},(e,f,b)->{
                if(f.getName().equals("apply"))return null;
                if(f.getName().equals("remove"))data.remove(b[0]);
                else if(f.getName().startsWith("put"))data.put((String)b[0],b[1]);
                else throw new AssertionError(f);
                return e;
            });
            if(op.equals("contains"))return data.containsKey(a[0]);
            if(op.equals("getAll"))return new HashMap<>(data);
            if(op.startsWith("get"))return data.getOrDefault(a[0],a[1]);
            throw new AssertionError(m);
        });
    }
    public static void main(String[] args) {
        SharedPreferences p=preferences(),old=preferences();
        ProfileStore.initialize(old,false);
        check(!old.contains("fisheye_side") && ProfileStore.load(old,true).preset==1,"upgrade fallback");
        old.edit().putBoolean("mirror_fisheye",false).putInt("lens_r_preset",2).apply();
        ProfileStore.initialize(old,true);
        check(!old.getBoolean("mirror_fisheye",true) && ProfileStore.load(old,false).preset==2,"retain settings");
        ProfileStore.initialize(p,true);
        check(p.getBoolean("mirror_fisheye",false)&&p.getBoolean("fisheye_side",false),"new defaults");
        for(boolean left:new boolean[]{false,true}) {
            ViewProfile road=ProfileStore.load(p,left);
            check(road.road && road.preset==6 && road.strength(p.getInt("dewarp_fisheye",0))==240,"projection");
            ViewProfile a=ViewGesture.adjust(road,true,.04,0,1.25,10);
            ViewProfile b=ViewGesture.adjust(road,false,.04,0,.8,10);
            // Ce2.1.8 uses the wider span420 for the left ROAD default only.
            check(a.road && a.preset==4 && a.span==(left?336:244)
                    && b.span==(left?520:381),"pinch holds lens");
            check(a.x>road.x && b.x<road.x && a.rotation>road.rotation && b.rotation<road.rotation,"mirrored drag/roll");
        }
        check(ViewGesture.MODES.length==3 && ViewGesture.tab(2)==-1
                && ViewGesture.tab(ViewProfile.CUSTOM)==-1,"legacy/custom not a preset");
        String[] labels={"后视镜视野","中后视野","近车身"};
        for(boolean left:new boolean[]{true,false}) {
            SharedPreferences test=preferences();
            int[] grid=new int[1280*720];
            for(int at=0;at<grid.length;at++)grid[at]=0xff000000 | ((at%640)/3)<<8 | ((at/1280%360)/2);
            int[] centers=new int[3];
            for(int i=0;i<3;i++) {
                int mode=ViewGesture.MODES[i];
                ViewProfile v=ViewProfile.preset(mode,left);
                check(ViewGesture.label(i).equals(labels[i]) && ViewGesture.tab(v.preset)==i,"preset mapping");
                check(!ViewGesture.distinctCustom(v.asCustom(),left),"no duplicate custom");
                SideView crop=new SideView(v,left,826,518);
                centers[i]=crop.sample(grid,left,true,v.strength(1),.5,.5);
                for(int prev=0;prev<i;prev++)
                    check(Math.abs(((centers[prev]>>8)&255)-((centers[i]>>8)&255))>6,"distinct crop centres");
                ProfileStore.save(test,left,v,null);
                check(!ProfileStore.hasCustom(test,left) && ProfileStore.load(test,left).sameView(v),"preset save");
            }
            ViewProfile custom=ViewGesture.adjust(ViewProfile.preset(6,left),true,.02,.01,1.1,0);
            ProfileStore.save(test,left,custom,custom);
            ProfileStore.save(test,left,ViewProfile.preset(3,left),null);
            check(ProfileStore.hasCustom(test,left) && ProfileStore.custom(test,left).sameView(custom)
                    && ViewGesture.distinctCustom(custom,left),"custom survives presets");
        }
        WindowDraft d=new WindowDraft(p,2400,1200);
        Box base=d.box(0);
        for(float ratio:new float[]{1f,.415f,.24f}) {
            check(WindowDraft.onGrip(base,ratio,base.w-WindowDraft.grip(base,ratio),base.h*.5f),"resize target");
            check(!WindowDraft.onGrip(base,ratio,base.w*.5f,base.h*.5f),"drag centre");
        }
        d.resize(0,base,100);
        check(d.box(0).w==base.w+100 && d.box(0).y==base.y,"edge resize");
        d.resize(0,base,-2000);
        check(d.box(0).w==440,"minimum not reset");
        d=new WindowDraft(p,2400,1200);
        for(int mode=0;mode<5;mode++) {
            d.mode=mode;
            for(int i=0;i<d.count();i++)check(d.box(i).y>=SettingsLayout.SAFE_TOP,"default top edge");
        }
        d.mode=0;
        d.move(0,132,88,826);
        d.save(p);
        d=new WindowDraft(p,2400,1200);
        check(d.box(0).y==88,"preserve manually placed window");
        d.reset();
        check(d.box(0).y==180,"reset moves below header");
        Map<String,?> before=p.getAll();
        d.move(0,1570,202,826);
        check(d.box(0).x==1574,"split snap");
        check(before.equals(p.getAll()),"no draft writes");
        d.mode=2;
        check(d.box(0).x==1574 && d.left(0) && !d.left(1),"left turn primary");
        d.move(1,1600,202,660);
        check(d.conflictMode()==2,"conflict");
        d.move(1,120,202,660);
        d.mode=4;
        d.move(0,140,200,700);
        d.move(1,1240,276,900);
        d.save(p);
        d=new WindowDraft(p,2400,1200);
        check(d.box(0).x==1574 && d.box(0).w==826,"primary separate");
        d.mode=2;
        check(d.box(1).w==660 && d.box(1).x==120,"warning persisted");
        d.mode=4;
        check(d.box(0).w==700 && d.box(1).w==900,"hazards independent");
        d.mode=0; d.toggleSync(); d.move(0,350,178,720); d.mode=1;
        check(d.box(0).x==350 && d.box(0).w==720,"sync");
        d.toggleSync();d.mode=0;
        check(d.box(0).x==1574,"restore unsynced");
        for(int mode=0;mode<5;mode++) {
            d.mode=mode;
            for(boolean smart:new boolean[]{false,true}) {
                d.smart=smart;
                for(int i=0;i<d.count();i++)for(int w=100;w<3000;w+=101)for(int x=-500;x<2900;x+=310) {
                    d.move(i,x,x/2,w);
                    Box box=d.box(i);
                    check(box.x>=120 && box.x+box.w<=2400 && box.y>=0 && box.y+box.h<=1080,"bounds");
                    check(Math.abs(box.h-box.w/SideView.aspect(true))<=.51,"aspect");
                    if(mode==4)check(!WarningPlacement.overlaps(d.box(0),d.box(1)),"dual");
                    if(smart)check(!d.conflict(),"avoidance");
                }
            }
        }
        System.out.println("PASS: fresh/upgrade, gesture direction, drafts, sync, all five layouts");
    }
}
