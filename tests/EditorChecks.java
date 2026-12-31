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
    static void verifyCards() {
        for(boolean left:new boolean[]{true,false}) for(int strength:new int[]{0,60,240})
        for(boolean mirror:new boolean[]{true,false}) for(int y:new int[]{-110,60,110}) {
            ViewProfile p=new ViewProfile(4,left?-150:173,y,left?200:-220,left?420:305,strength==0?0:100,true);
            ViewGesture.Limits limit=new ViewGesture.Limits(p,left,826,518,strength);
            ViewProfile zoom=limit.fit(limit.drag(p,mirror,0,1.25));
            int expected=(int)Math.round(Math.min(limit.width,p.span)/1.25);
            check(zoom.span==expected,"edge zoom expected "+expected+" got "+zoom.span);
            RoadLens lens=new RoadLens(zoom,left);
            check(Math.abs((strength==0?lens.rawSpan:lens.span)-expected)<.01,"visible zoom mismatch");
            check(zoom.x==p.x && zoom.y==p.y && zoom.rotation==p.rotation,"pinch moved centre or roll");
            ViewGesture.Limits again=new ViewGesture.Limits(zoom,left,826,518,strength);
            check(Math.abs(again.fit(again.drag(zoom,mirror,0,.8)).span-Math.min(limit.width,p.span))<=1,"pinch reversal");
            SharedPreferences store=preferences();
            ProfileStore.initialize(store,true);
            ProfileStore.save(store,left,zoom,zoom);
            WindowDraft d=new WindowDraft(store,2400,1200);
            d.mode=WindowDraft.sceneForWarning(left);
            d.crop(1,zoom);
            d.save(store);
            check(ProfileStore.load(store,left).sameView(zoom) && ProfileStore.warning(store,left).sameView(zoom),"sub-200 roundtrip");
        }
        for(boolean left:new boolean[]{true,false}) {
            SharedPreferences state=preferences();
            ProfileStore.initialize(state,true);
            ProfileStore.selectSide(state,left,ViewProfile.REAR);
            ViewProfile rear=ProfileStore.load(state,left);
            WindowDraft independent=new WindowDraft(state,2400,1200);
            independent.mode=WindowDraft.sceneForWarning(left);
            independent.followMain(false);
            check(independent.profile(1).sameView(rear),"rear preset on unsynced side");
            ViewProfile legacy=new ViewProfile(4,left?-80:80,0,left?147:-162,380,-1,false,true);
            ProfileStore.save(state,left,legacy,legacy);
            check(ProfileStore.load(state,left).degrees(left)==(left?14.65:-16.15),"legacy custom roll");
            ViewProfile moved=ViewGesture.adjust(rear,true,.03,1.15);
            moved=new ViewGesture.Limits(moved,left,826,518,70).fit(moved);
            check(moved.degrees(left)==rear.degrees(left),"pan/pinch rounded calibrated roll");
            ViewProfile changed=moved.edited(moved.x,moved.y,moved.rotation+1,moved.span,80);
            check(changed.degrees(left)==(moved.rotation+1)/10.,"advanced roll ignored");
            check(moved.edited(moved.x,1,moved.rotation,moved.span,50).degrees(left)==rear.degrees(left),
                    "unrelated slider changed roll");
            ProfileStore.save(state,left,moved,moved);
            WindowDraft w=new WindowDraft(state,2400,1200);
            w.mode=WindowDraft.sceneForWarning(left);
            w.warningCrop(moved);
            w.save(state);
            ProfileStore.selectSide(state,left,ViewProfile.ROAD);
            ProfileStore.selectSide(state,left,ViewProfile.REAR);
            for(boolean sub:new boolean[]{true,false})
                check(ProfileStore.forSlot(state,left,sub).degrees(left)==rear.degrees(left),"lost roll on restore");
            ViewProfile old=new ViewProfile(4,moved.x,moved.y,moved.rotation,moved.span,-1,false);
            ProfileStore.save(state,left,old,old);
            check(ProfileStore.load(state,left).degrees(left)==old.rotation/10.,"explicit angle overwritten");
            check(ViewGesture.adjust(ViewProfile.preset(0,left),true,0,1).preset==0,"vertical movement changed legacy crop");
            for(int strength:new int[]{0,240}) for(boolean mirror:new boolean[]{true,false}) {
                ViewProfile edge=new ViewProfile(4,200,110,350,520,100,true);
                ViewGesture.Limits bounds=new ViewGesture.Limits(edge,left,826,518,strength);
                check(bounds.drag(edge,mirror,0,1)==edge,"vertical drag altered effective crop");
                ViewProfile shift=bounds.drag(edge,mirror,mirror?-.1:.1,1);
                check(shift.x==200+Math.round(-.1*bounds.width),"edge drag used stored span");
                check(shift.y==edge.y && shift.rotation==edge.rotation,"pan changed pitch/roll");
            }
        }
        SharedPreferences prefs=preferences();
        ProfileStore.initialize(prefs,true);
        ProfileStore.selectSide(prefs,false,ViewProfile.REAR);
        check(ProfileStore.load(prefs,true).road && !ProfileStore.load(prefs,false).road,"separate side presets");
        WindowDraft draft=new WindowDraft(prefs,2400,1200);
        draft.mode=0;
        ViewProfile left=ViewGesture.adjust(draft.profile(0),true,.02,1.25);
        draft.crop(0,left);
        check(!ProfileStore.load(prefs,true).sameView(left),"draft does not persist");
        draft.mode=3;
        check(draft.profile(1).sameView(left),"follow updated main");
        ViewProfile sub=ViewGesture.adjust(left,true,.02,1.15);
        draft.crop(1,sub);
        draft.save(prefs);
        ProfileStore.selectSide(prefs,true,ViewProfile.REAR);
        ProfileStore.selectSide(prefs,true,ProfileStore.FREE);
        ProfileStore.selectSide(prefs,true,ViewProfile.ROAD);
        check(ProfileStore.load(prefs,true).sameView(left) && ProfileStore.warning(prefs,true).sameView(sub)
                && ProfileStore.load(prefs,false).family()==ViewProfile.REAR,"restore independent crops after free");
        for(boolean l:new boolean[]{true,false}) for(boolean road:new boolean[]{true,false})
        for(int strength:new int[]{0,240}) for(int rotation:new int[]{-350,0,200,350})
        for(int offset:new int[]{0,110,200}) for(int span:new int[]{200,388,520}) {
            ViewProfile p=new ViewProfile(4,offset,-offset,rotation,span,strength==0?0:100,road);
            ViewGesture.Limits range=new ViewGesture.Limits(p,l,826,518,strength);
            ViewProfile q=range.fit(p);
            check(q.sameView(range.fit(q)) && q.rotation==rotation && q.span<=range.width && q.span>=range.minWidth,"stable bounds");
            check(range.minWidth<range.width,"zoom slider disabled");
            check(range.fit(range.drag(q,true,0,10)).span==range.minWidth,"pinch lower limit");
            check(range.fit(range.drag(q,true,0,.1)).span==range.width,"pinch upper limit");
            if(road) {
                RoadLens lens=new RoadLens(q,l);
                double actual=strength==0?lens.rawSpan:lens.span;
                check(Math.abs(Math.min(q.span,range.width)-actual)<1.1,"effective projection width");
            } else {
                SideView view=new SideView(q,l,826,518);
                check(Math.abs(view.cx-(l?320:960)-q.x)<.001 && Math.abs(view.cy-540-q.y)<.001
                        && Math.abs(826/view.scale-q.span)<.001,"all offsets visible");
            }
        }
    }
    static void sideOptions() {
        SharedPreferences p=preferences();
        check(!ProfileStore.mirror(p,true),"uninitialized legacy preference");
        ProfileStore.initialize(p,true);
        check(ProfileStore.mirror(p,true) && ProfileStore.mirror(p,false),"default mirrors");
        p.edit().putBoolean(BranchFisheyeHook.KEY_MIRROR,false).apply();
        check(!ProfileStore.mirror(p,true) && !ProfileStore.mirror(p,false),"legacy mirror off");
        SharedPreferences.Editor e=p.edit();
        ProfileStore.putMirrors(e,true,false); e.apply();
        check(ProfileStore.mirror(p,true) && !ProfileStore.mirror(p,false),"independent mirror");
        WindowDraft d=new WindowDraft(p,2400,1200);
        d.mode=2;
        Box m=d.box(0),b=d.box(1);
        d.dragTo(0,128,15,m.w);
        check(d.box(0).x==128 && d.box(0).y==15,"no snap while moving");
        d.dragTo(0,1390,280,m.w);
        check(d.box(1).x==b.x,"no swap at centre");
        d.finishDrag(0,true);
        check(!d.modified && d.box(0).x==m.x,"cancel restores");
        d.dragTo(0,128,15,m.w);d.finishDrag(0,false);
        check(d.box(0).x==120 && d.box(0).y==0,"snap on release");
        d.smart=true;
        d.dragTo(1,155,44,b.w);
        check(d.box(1).x==155 && d.box(1).y==44,"smart suspended");
        d.finishDrag(1,false);
        check(!d.conflict(),"smart resumed");
        d.followMain(false); d.choose(1,3);
        ViewProfile raw=d.profile(1);
        check(raw.raw() && raw.strength(3)==0 && raw.degrees(false)==0 && raw.span==625,"native angle");
        check(Math.abs(d.box(1).w-d.box(1).h*16./9)<1,"native aspect");
        ViewProfile zoom=new ViewGesture.Limits(raw,false,826,465,0).drag(raw,false,.05,1.3);
        check(zoom.raw() && zoom.span<625 && zoom.x<0,"raw pinch pan");
        d.crop(1,zoom);d.choose(1,2);d.choose(1,3);d.save(p);
        ProfileStore.migrateFollow(p);
        check(ProfileStore.forSlot(p,false,true).sameView(zoom) && ProfileStore.load(p,false).road,"native saved separately");
        d.followMain(true);d.save(p);
        d=new WindowDraft(p,2400,1200);d.mode=2;d.followMain(false);
        check(d.profile(1).sameView(zoom) && d.choice(0)==1,"restore raw after sync");
        System.out.println("PASS: per-side mirror, raw warning crop, continuous drag, cancellation and release");
    }
    static void freePositions() {
        SharedPreferences p=preferences();
        p.edit().putInt("pa_overlay_w",720).putBoolean("pa_overlay_pos_recorded",true)
                .putInt("pa_overlay_pos_x",440).putInt("pa_overlay_pos_y",220)
                .putInt("pb_last_pos_x",77).putInt("pb_last_pos_y",80).apply();
        for(String slot:new String[]{"pa_","pb_"}) {
            int base=slot.equals("pa_")?100:200;
            for(String side:new String[]{"RIGHT","LEFT"}) {
                boolean l=side.equals("LEFT");
                String key=slot+(l?"l_":"r_");
                check(FreePosition.readPrefix(p,slot,side).equals(slot),"inherit only legacy geometry");
                p.edit().putBoolean(key+"overlay_pos_recorded",true).putInt(key+"overlay_pos_x",base+(l?1:2)).apply();
                check(FreePosition.readPrefix(p,slot,side).equals(slot),"ignore incomplete coordinate pair");
                p.edit().putInt(key+"overlay_pos_y",base+(l?3:4)).apply();
                if(slot.equals("pa_")) {
                    check(FreePosition.primaryKey(side,"overlay_pos_x").equals(key+"overlay_pos_x"),"edit direction");
                    check(FreePosition.primaryKey(l?"left_":"right_","last_pos_y").equals(key+"last_pos_y"),"drag direction");
                }
            }
        }
        for(int i=0;i<20;i++) {
            boolean l=i%2==0;
            String slot=i%4<2?"pa_":"pb_";
            int base=slot.equals("pa_")?100:200;
            String key=FreePosition.readPrefix(p,slot,l?"LEFT":"RIGHT");
            check(p.getInt(key+"overlay_pos_x",-1)==base+(l?1:2)
                    && p.getInt(key+"overlay_pos_y",-1)==base+(l?3:4),"switch side "+i);
        }
        check(FreePosition.readPrefix(p,"pa_",null).equals("pa_"),"never infer a side from stale data");
        SharedPreferences.Editor edit=p.edit();
        FreePosition.reset(edit);edit.apply();
        check(p.getAll().size()==1 && p.getInt("pa_overlay_w",0)==720,"reset position including old fallback only");
    }
    static void dockEdges() {
        for(int mode=0;mode<5;mode++){
            SharedPreferences p=preferences();
            ProfileStore.initialize(p,true);
            WindowDraft draft=new WindowDraft(p,2400,1200);
            draft.mode=mode;
            int slot=mode==3?1:0;
            int width=draft.box(slot).w;
            draft.dragTo(slot,-300,1500,width);
            Box drag=draft.box(slot);
            check(drag.x==120 && drag.y+drag.h==1080,"dock edge while moving "+mode);
            draft.finishDrag(slot,false);
            draft.save(p);
            WindowDraft restored=new WindowDraft(p,2400,1200);
            restored.mode=mode;
            Box saved=restored.box(slot);
            check(saved.x==120 && saved.y+saved.h==1080,"dock edge after restore "+mode);
            check(!restored.conflict(),"no overlap "+mode);
        }
    }

    public static void main(String[] args) {
        dockEdges();
        freePositions();
        for(boolean left:new boolean[]{true,false}) {
            SharedPreferences store=preferences();
            ViewProfile legacy=new ViewProfile(4,-100,23,80,400,73);
            ProfileStore.save(store,left,legacy,legacy);
            check(!ProfileStore.load(store,left).rearFit,"legacy crop must retain radial model");
            ViewProfile preset=ViewProfile.preset(ViewProfile.REAR,left);
            ViewProfile pan=preset.edited(preset.x,0,preset.rotation,preset.span,preset.correction);
            ProfileStore.save(store,left,pan,pan);
            check(pan.rearFit && ProfileStore.load(store,left).sameView(pan),"edited rear calibration");
            SharedPreferences.Editor editor=store.edit();
            ProfileStore.putWarning(store,editor,left,pan);
            editor.apply();
            check(ProfileStore.warning(store,left).sameView(pan),"independent rear calibration");
        }
        sideOptions();
        verifyCards();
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
            ViewProfile a=ViewGesture.adjust(road,true,.04,1.25);
            ViewProfile b=ViewGesture.adjust(road,false,.04,.8);
            // Ce2.1.8 uses the wider span420 for the left ROAD default only.
            check(a.road && a.preset==4 && a.span==(left?336:244)
                    && b.span==(left?520:381),"pinch holds lens");
            check(a.x>road.x && b.x<road.x && a.rotation==road.rotation && b.rotation==road.rotation && a.y==road.y && b.y==road.y,"horizontal only");
        }
        check(ViewGesture.MODES.length==2 && ViewGesture.tab(ViewProfile.NEAR)==-1 && ViewGesture.tab(2)==-1
                && ViewGesture.tab(ViewProfile.CUSTOM)==-1,"legacy/custom not a preset");
        String[] labels={"后视镜视野","中后视野"};
        check(java.util.Arrays.equals(SettingsLayout.VIEW_MODES,new String[]{"后视镜视野","中后视野","自由布局"}),"3 view modes");
        checkSwitching();
        for(boolean left:new boolean[]{true,false}) {
            SharedPreferences test=preferences();
            int[] grid=new int[1280*720];
            for(int at=0;at<grid.length;at++)grid[at]=0xff000000 | ((at%640)/3)<<8 | ((at/1280%360)/2);
            int[] centers=new int[labels.length];
            for(int i=0;i<labels.length;i++) {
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
            ViewProfile custom=ViewGesture.adjust(ViewProfile.preset(6,left),true,.02,1.1);
            ProfileStore.save(test,left,custom,custom);
            RoadLens restored=new RoadLens(ProfileStore.load(test,left),left);
            ViewProfile equivalent=new ViewProfile(ViewProfile.ROAD,custom.x,custom.y,
                    custom.rotation,custom.span,custom.correction);
            check(java.util.Arrays.equals(restored.rays,new RoadLens(equivalent,left).rays),
                    "saved custom must keep the preset projection");
            ProfileStore.save(test,left,ViewProfile.preset(3,left),null);
            check(ProfileStore.hasCustom(test,left) && ProfileStore.custom(test,left).sameView(custom)
                    && ViewGesture.distinctCustom(custom,left),"custom survives presets");
        }
        checkWarningCrop();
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
        d.modified=true;
        d.save(p);
        check(!d.modified && d.mode==4 && d.box(1).w==900,"save in place keeps preview scene");
        check(WindowDraft.MODES.length==5 && WindowDraft.MODES[4].equals("双闪"),"five preview scenes");
        d.mode=3;
        check(!d.left(0) && d.left(1) && d.mixed(),"right turn and left warning");
        d.save(p);
        check(!d.modified && d.mode==3,"second save stays in mixed mode");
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
        System.out.println("PASS: fresh/upgrade, gestures, independent warning crops, drafts, sync, all five layouts");
    }
    private static void checkChoices() {
        SharedPreferences p=preferences();
        ProfileStore.initialize(p,true);
        WindowDraft d=new WindowDraft(p,2400,1200);
        d.mode=3;
        check(d.followsMain(),"sync default");
        d.followMain(false);
        check(d.choice(0)==1 && d.choice(1)==1,"both independent");
        d.followMain(true);
        check(d.followsMain(),"both follow");
        d.choose(0,2);
        check(!d.profile(1).road && d.profile(0).road && ProfileStore.warning(p,true)==null,"pending rear only");
        ViewProfile r=ViewGesture.adjust(d.profile(1),true,.04,1.2);
        d.crop(1,r); d.choose(0,1);
        ViewProfile m=ViewGesture.adjust(d.profile(1),true,.01,1.12);
        d.crop(1,m); d.choose(0,2);
        check(d.profile(1).sameView(r),"draft remembers two independent families");
        d.save(p);
        for(int i=0;i<12;i++){
            ProfileStore.selectSide(p,true,i%2==0?5:6);
            check(ProfileStore.forSlot(p,true,true).sameView(r) && ProfileStore.warning(p,false)==null,"independent survives switching");
        }
        d=new WindowDraft(p,2400,1200);
        d.choose(0,0); d.save(p);
        check(ProfileStore.warning(p,true)==null,"explicit follow");
        d=new WindowDraft(p,2400,1200);
        d.choose(0,1); d.save(p);
        check(ProfileStore.warning(p,true).sameView(m),"independent restored");
        ProfileStore.migrateFollow(p);
        check(ProfileStore.warning(p,true).sameView(m) && ProfileStore.warning(p,false)!=null,"mixed upgrade");
        d=new WindowDraft(p,2400,1200);
        d.followMain(true);
        d.save(p);
        ProfileStore.selectSide(p,true,ViewProfile.REAR);
        ProfileStore.migrateFollow(p);
        check(ProfileStore.warning(p,true)==null && ProfileStore.warning(p,false)==null,"both follow after reload");
        d=new WindowDraft(p,2400,1200);
        d.followMain(false);
        d.save(p);
        check(ProfileStore.warning(p,true).sameView(m) && ProfileStore.warning(p,false)!=null,"restore after changing main family");
    }
    private static void checkSwitching() {
        checkChoices();
        SharedPreferences p=preferences();
        ProfileStore.initialize(p,true);
        check(ProfileStore.mode(p)==ViewProfile.ROAD,"default mirror");
        ViewProfile a=ViewGesture.adjust(ProfileStore.load(p,true),true,.08,1.2);
        ProfileStore.save(p,true,a,a);
        WindowDraft d=new WindowDraft(p,2400,1200);
        d.mode=WindowDraft.sceneForWarning(true);
        // Seed a legacy per-mode crop before the first explicit choice.
        SharedPreferences.Editor legacy=p.edit();
        ProfileStore.putWarning(p,legacy,true,a); legacy.apply();
        ProfileStore.selectMode(p,ViewProfile.REAR);
        check(ProfileStore.mode(p)==ViewProfile.REAR && ProfileStore.warning(p,true)==null,"fresh rear family");
        for(boolean left:new boolean[]{true,false}) {
            WindowDraft r=new WindowDraft(p,2400,1200);
            r.mode=WindowDraft.sceneForWarning(left);
            check(r.mixed() && r.left(1)==left && r.left(0)!=left,"shortcut picks warning direction");
            check(r.profile(1).preset==ViewProfile.REAR && r.profile(0).preset==ViewProfile.REAR,"both rear");
        }
        ViewProfile b=ViewGesture.adjust(ProfileStore.load(p,true),true,-.02,1.1);
        ProfileStore.save(p,true,b,b);
        d=new WindowDraft(p,2400,1200);
        d.mode=WindowDraft.sceneForWarning(true);
        legacy=p.edit(); ProfileStore.putWarning(p,legacy,true,b); legacy.apply();
        for(int i=0;i<2;i++) {
            ProfileStore.selectMode(p,ProfileStore.FREE);
            check(ProfileStore.mode(p)==ProfileStore.FREE,"free layout");
            ProfileStore.selectMode(p,ViewProfile.ROAD);
            check(ProfileStore.mode(p)==ViewProfile.ROAD && ProfileStore.load(p,true).sameView(a)
                    && ProfileStore.warning(p,true).sameView(a),"restore mirror adjustments");
            ProfileStore.selectMode(p,ViewProfile.REAR);
            check(ProfileStore.load(p,true).sameView(b) && ProfileStore.warning(p,true).sameView(b),"restore rear adjustments");
        }
        SharedPreferences old=preferences();
        ProfileStore.initialize(old,true);
        ProfileStore.save(old,true,ViewProfile.preset(ViewProfile.NEAR,true),null);
        check(ProfileStore.mode(old)==-1 && ProfileStore.load(old,true).preset==ViewProfile.NEAR,"no silent migration");
        ProfileStore.selectMode(old,ViewProfile.ROAD);
        check(ProfileStore.mode(old)==ViewProfile.ROAD && ProfileStore.load(old,true).road,"retire legacy preset on choice");
    }
    private static void checkWarningCrop() {
        SharedPreferences p=preferences();
        ProfileStore.initialize(p,true);
        WindowDraft d=new WindowDraft(p,2400,1200);
        Map<String,?> before=p.getAll();
        ViewProfile[] expected=new ViewProfile[2];
        for(int side=0;side<2;side++) {
            boolean left=side==0;
            d.mode=left?3:2;
            check(!d.independent() && d.profile(1).sameView(ProfileStore.load(p,left)),"follow default");
            Box box=d.box(1);
            expected[side]=ViewGesture.adjust(d.profile(1),true,.04,1.25);
            d.warningCrop(expected[side]);
            check(d.modified && d.independent() && d.profile(1).sameView(expected[side]),"draft crop");
            check(d.box(1).x==box.x && d.box(1).w==box.w && d.box(1).h==box.h,"keep geometry");
        }
        check(before.equals(p.getAll()),"no early writes");
        int rev=p.getInt(ProfileStore.REVISION,0);
        d.save(p);
        check(p.getInt(ProfileStore.REVISION,0)==rev+1 && !d.modified,"publish both crops once");
        d=new WindowDraft(p,2400,1200);
        for(int mode=0;mode<5;mode++) {
            d.mode=mode;
            for(int slot=0;slot<d.count();slot++) {
                boolean left=d.left(slot), warning=d.mixed() && slot==1;
                ViewProfile want=warning?expected[left?0:1]:ViewProfile.preset(ViewProfile.ROAD,left);
                check(want.sameView(d.profile(slot)) && want.sameView(ProfileStore.forSlot(p,left,warning)),
                        "match preview and live "+mode+"/"+slot);
            }
        }
        d.mode=4; d.warningCrop(null);
        check(!d.modified,"hazards cannot change crop");
        d.mode=2; d.warningCrop(null); d.save(p);
        ProfileStore.save(p,false,ViewProfile.preset(ViewProfile.NEAR,false),null);
        ProfileStore.save(p,true,ViewProfile.preset(ViewProfile.NEAR,true),null);
        check(ProfileStore.forSlot(p,false,true).preset==ViewProfile.NEAR,"right follows future changes");
        check(ProfileStore.forSlot(p,true,true).sameView(expected[0]),"left retains its projection");
        check(ProfileStore.forSlot(p,true,false).preset==ViewProfile.NEAR,"main unaffected");
    }
}
