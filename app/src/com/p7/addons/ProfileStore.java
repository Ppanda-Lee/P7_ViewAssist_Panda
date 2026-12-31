package com.p7.addons;

import android.content.SharedPreferences;

final class ProfileStore {
    static final String REVISION = "view_revision";
    private static final String UPPER_SIDES="avm_sides_upper";
    static SideRow sideRow(SharedPreferences prefs) {
        return prefs.getBoolean(UPPER_SIDES,false)?SideRow.UPPER:SideRow.LOWER;
    }
    static void setSideRow(SharedPreferences prefs,boolean upper) {
        prefs.edit().putBoolean(UPPER_SIDES,upper)
            .putInt(REVISION,prefs.getInt(REVISION,0)+1).apply();
    }
    static final String LAST_LEFT = "last_profile_left";

    // Missing settings on an upgrade still mean the old defaults.
    static synchronized void initialize(android.content.Context context) {
        SharedPreferences prefs=context.getSharedPreferences("cameraassist",0);
        if(prefs.contains("ce36_initialized")) { migrateFollow(prefs); return; }
        boolean fresh;
        try {
            android.content.pm.PackageInfo pkg=context.getPackageManager().getPackageInfo(context.getPackageName(),0);
            fresh=pkg.firstInstallTime==pkg.lastUpdateTime;
        } catch (android.content.pm.PackageManager.NameNotFoundException e) { return; }
        initialize(prefs,fresh);
        migrateFollow(prefs);
    }

    static void initialize(SharedPreferences prefs,boolean fresh) {
        if(prefs.contains("ce36_initialized")) return;
        SharedPreferences.Editor edit=prefs.edit().putBoolean("ce36_initialized",true);
        if(fresh && !prefs.contains(REVISION) && !prefs.contains(SideView.WIDE)
                && !prefs.contains(BranchFisheyeHook.KEY_FISHEYE_SIDE)
                && !prefs.contains(BranchFisheyeHook.KEY_MIRROR)
                && !prefs.contains(BranchFisheyeHook.KEY_DEWARP)
                && !prefs.contains("lens_l_preset") && !prefs.contains("lens_r_preset")) {
            freshView(edit);
        }
        edit.apply();
    }

    static void freshView(SharedPreferences.Editor edit) {
        edit.putBoolean(BranchFisheyeHook.KEY_FISHEYE_SIDE,true)
            .putBoolean(BranchFisheyeHook.KEY_MIRROR,true)
            .putInt(BranchFisheyeHook.KEY_DEWARP,1)
            .putInt("lens_l_preset",ViewProfile.ROAD).putInt("lens_r_preset",ViewProfile.ROAD)
            .putInt(REVISION,1);
    }
    // Legacy builds had one shared flag. Preserve its old fallback on upgrades. Fresh installs explicitly enable it.
    static boolean mirror(SharedPreferences p,boolean left) {
        return p.getBoolean(left?"mirror_side_l":"mirror_side_r",
                p.getBoolean(BranchFisheyeHook.KEY_MIRROR,false));
    }
    static void putMirrors(SharedPreferences.Editor e,boolean left,boolean right) {
        e.putBoolean("mirror_side_l",left).putBoolean("mirror_side_r",right);
    }
    static final int FREE = -2;
    private static final String MODE="active_view_family";
    private static String legacy(boolean left) { return left ? "lens_l_" : "lens_r_"; }
    private static String key(SharedPreferences p,boolean left) {
        int id=p.getInt(MODE+(left?"_l":"_r"),p.getInt(MODE,-1));
        return id<0 ? legacy(left) : "mode_"+id+"_"+legacy(left);
    }
    // Existing test builds may have a single independently edited side.
    // Preserve it and seed the other side from its current main crop once.
    static void migrateFollow(SharedPreferences p) {
        if(p.contains("sub_pair_v1")) return;
        SharedPreferences.Editor e=p.edit().putBoolean("sub_pair_v1",true);
        ViewProfile[] previous={warning(p,true),warning(p,false)};
        boolean independent=previous[0]!=null || previous[1]!=null;
        for(int i=0;i<2;i++) {
            boolean left=i==0;
            String key=choiceKey(left);
            if(!independent) { e.putInt(key,0); continue; }
            ViewProfile crop=previous[i]!=null?previous[i]:load(p,left).asCustom();
            int id=crop.raw()?3:crop.road?1:2;
            writeCrop(e,key+"_"+id+"_",crop);
            e.putInt(key,id).putInt(key+"_last",id);
        }
        e.putInt(REVISION,p.getInt(REVISION,0)+1).apply();
    }
    static int remembered(SharedPreferences p,boolean left) {
        return p.getInt(choiceKey(left)+"_last",0);
    }
    static int mode(SharedPreferences p) {
        if(!p.getBoolean(BranchFisheyeHook.KEY_FISHEYE_SIDE,false)) return FREE;
        int left=load(p,true).family();
        return left==load(p,false).family()?left:-1;
    }
    // Preserve the active legacy crops on upgrade. Seed each family just once
    // from matching sides. Free layout continues to use the stock geometry.
    static void selectMode(SharedPreferences p,int id) { select(p,id,-1); }
    static void selectSide(SharedPreferences p,boolean left,int id) { select(p,id,left?0:1); }
    private static void select(SharedPreferences p,int id,int side) {
        if(id!=FREE && id!=ViewProfile.ROAD && id!=ViewProfile.REAR)
            throw new IllegalArgumentException("view mode");
        if(mode(p)==id) return;
        SharedPreferences.Editor e=p.edit().putBoolean(BranchFisheyeHook.KEY_FISHEYE_SIDE,id!=FREE);
        if(id!=FREE) {
            for(boolean left:new boolean[]{true,false}) {
                if(side>=0 && side!=(left?0:1)) continue;
                e.putInt(MODE+(left?"_l":"_r"),id);
                String old=legacy(left), next="mode_"+id+"_"+old;
                if(p.contains(next+"preset")) continue;
                int preset=p.getInt(old+"preset",-1);
                boolean matches=preset==id || (preset==ViewProfile.CUSTOM && p.getBoolean(old+"road",false)==(id==ViewProfile.ROAD));
                e.putInt(next+"preset",matches?preset:id);
                if(p.getBoolean(old+"road",false)==(id==ViewProfile.ROAD)) copyCrop(p,e,old,next);
                if(p.getBoolean("warn_"+old+"road",false)==(id==ViewProfile.ROAD))
                    copyCrop(p,e,"warn_"+old,"warn_"+next);
            }
            if(side<0) e.putInt(MODE,id);
        }
        e.putInt(REVISION,p.getInt(REVISION,0)+1).apply();
    }
    private static void copyCrop(SharedPreferences p,SharedPreferences.Editor e,String from,String to) {
        if(!p.contains(from+"span") && !p.contains(from+"x")) return;
        for(String field:new String[]{"x","y","rotation","span","correction"})
            if(p.contains(from+field)) e.putInt(to+field,p.getInt(from+field,0));
        e.putBoolean(to+"road",p.getBoolean(from+"road",false));
        e.putBoolean(to+"rearFit",p.getBoolean(from+"rearFit",false));
        if(p.contains(from+"presetRoll")) e.putBoolean(to+"presetRoll",p.getBoolean(from+"presetRoll",false));
    }

    static void setFree(SharedPreferences p,boolean free) {
        p.edit().putBoolean(BranchFisheyeHook.KEY_FISHEYE_SIDE,!free)
                .putInt(REVISION,p.getInt(REVISION,0)+1).apply();
    }

    private static String familyKey(boolean left,int id) {
        return "mode_"+id+"_"+legacy(left);
    }

    static ViewProfile familyView(SharedPreferences p,boolean left,int id,boolean customOnly) {
        String k=familyKey(left,id);
        if(!p.contains(k+"preset")) k=legacy(left);
        ViewProfile custom=readCrop(p,k);
        if(custom!=null && custom.family()!=id) custom=null;
        if(customOnly) return custom;
        if(p.getInt(k+"preset",-1)==ViewProfile.CUSTOM && custom!=null) return custom;
        return ViewProfile.preset(id,left);
    }

    static void putFamily(SharedPreferences.Editor e,boolean left,ViewProfile view,
                          ViewProfile custom,boolean active) {
        int id=view.family();
        if(id<0) return;
        String k=familyKey(left,id);
        e.putInt(k+"preset",view.preset);
        if(custom!=null && custom.family()==id) writeCrop(e,k,custom);
        if(active) e.putInt(MODE+(left?"_l":"_r"),id);
    }

    static boolean hasCustom(SharedPreferences prefs,boolean left) {
        String k=key(prefs,left);
        return prefs.contains(k+"x") || prefs.contains(k+"span")
                || prefs.getInt(k+"preset",-1)==ViewProfile.CUSTOM;
    }

    static ViewProfile load(SharedPreferences prefs, boolean left) {
        int fallback = prefs.getBoolean(SideView.WIDE, true) ? 1 : 0;
        int preset = prefs.getInt(key(prefs,left)+"preset", fallback);
        return preset == ViewProfile.CUSTOM ? custom(prefs, left) : ViewProfile.preset(preset, left);
    }

    // Only the opposite WARN in a TURN + WARN pair has an independent crop.
    // No saved override means following the physical side's current view.
    static ViewProfile warning(SharedPreferences prefs,boolean left) {
        int choice=prefs.getInt(choiceKey(left),-1);
        if(choice==0) return null;
        if(choice>=1 && choice<=3) {
            ViewProfile saved=independent(prefs,left,choice);
            return saved!=null?saved:ViewProfile.preset(warningMode(choice),left).asCustom();
        }
        return readCrop(prefs,"warn_"+key(prefs,left));
    }
    private static String choiceKey(boolean left) {return left?"sub_l":"sub_r";}
    static int warningMode(int choice) {
        return choice==3?ViewProfile.RAW:ViewGesture.MODES[choice-1];
    }
    static ViewProfile independent(SharedPreferences p,boolean left,int choice) {
        String k=choiceKey(left)+"_"+choice+"_";
        if(choice==3) return p.contains(k+"span")?ViewProfile.raw(p.getInt(k+"x",0),p.getInt(k+"y",0),p.getInt(k+"span",ViewProfile.RAW_SPAN)):null;
        return readCrop(p,k);
    }
    static void putIndependent(SharedPreferences.Editor e,boolean left,int choice,ViewProfile[] crops) {
        String k=choiceKey(left);
        e.putInt(k,choice);
        for(int i=1;i<crops.length;i++) if(crops[i]!=null) writeCrop(e,k+"_"+i+"_",crops[i]);
    }
    private static ViewProfile readCrop(SharedPreferences prefs,String k) {
        if(!prefs.contains(k+"span")) return null;
        return new ViewProfile(ViewProfile.CUSTOM,prefs.getInt(k+"x",0),prefs.getInt(k+"y",0),
                prefs.getInt(k+"rotation",0),prefs.getInt(k+"span",388),
                prefs.getInt(k+"correction",-1),prefs.getBoolean(k+"road",false),prefs.getBoolean(k+"presetRoll",false),prefs.getBoolean(k+"rearFit",false));
    }

    static ViewProfile forSlot(SharedPreferences prefs,boolean left,boolean warningSlot) {
        ViewProfile value=warningSlot?warning(prefs,left):null;
        return value!=null?value:load(prefs,left);
    }

    static void putWarning(SharedPreferences p,SharedPreferences.Editor e,boolean left,ViewProfile value) {
        writeCrop(e,"warn_"+key(p,left),value);
    }
    private static void writeCrop(SharedPreferences.Editor e,String k,ViewProfile value) {
        if(value==null) {
            e.remove(k+"x").remove(k+"y").remove(k+"span").remove(k+"rotation")
                    .remove(k+"road").remove(k+"correction").remove(k+"presetRoll").remove(k+"rearFit");
        } else {
            e.putInt(k+"x",value.x).putInt(k+"y",value.y).putInt(k+"span",value.span)
                    .putInt(k+"rotation",value.rotation).putBoolean(k+"road",value.road)
                    .putInt(k+"correction",value.correction).putBoolean(k+"presetRoll",value.presetRoll).putBoolean(k+"rearFit",value.rearFit);
        }
    }

    static ViewProfile custom(SharedPreferences prefs, boolean left) {
        String k = key(prefs,left);
        if(!prefs.contains(k+"x") && !prefs.contains(k+"span") &&
                prefs.getInt(k+"preset",-1)==ViewProfile.ROAD) return ViewProfile.preset(ViewProfile.ROAD,left).asCustom();
        ViewProfile base = ViewProfile.preset(1,left);
        return new ViewProfile(ViewProfile.CUSTOM, prefs.getInt(k+"x", base.x),
                prefs.getInt(k+"y",base.y), prefs.getInt(k+"rotation",base.rotation),
                prefs.getInt(k+"span",base.span), prefs.getInt(k+"correction",-1),
                prefs.getBoolean(k+"road",false),prefs.getBoolean(k+"presetRoll",false),prefs.getBoolean(k+"rearFit",false));
    }

    static void save(SharedPreferences prefs, boolean left, ViewProfile selected, ViewProfile custom) {
        SharedPreferences.Editor edit=prefs.edit();
        putProfile(prefs,edit,left,selected,custom);
        edit.putInt(REVISION, prefs.getInt(REVISION,0)+1).apply();
    }
    static void putProfile(SharedPreferences prefs, SharedPreferences.Editor edit, boolean left,
                           ViewProfile selected,ViewProfile custom) {
        String k=key(prefs,left);
        edit.putInt(k+"preset",selected.preset);
        // Selecting a preset alone must not manufacture a custom view.
        if (custom!=null) writeCrop(edit,k,custom);
    }
}
