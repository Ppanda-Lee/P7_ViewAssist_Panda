package com.p7.addons;
import java.lang.reflect.*;
import android.os.Handler;

// Drive the real hooks with a fixed clock. Stop at the signal watchdog before Camera2 opens.
public class FieldRegression {
    public Object signalGate=this;
    public Object snapshot(){return this;}
    public boolean factoryCameraForeground,narrowAssistActive,factoryCameraActive,narrowActive,
        glRelayMode=true,glRelayDisabled,slotPShown,slotSShown,evtTurnLeft,evtTurnRight,evtWarnLeft,evtWarnRight,slotEditActive;
    public long rExitSuppressUntilMs;
    static int failures;
    static void check(String name,boolean ok) {
        if(!ok)failures++;
        System.out.println((ok?"PASS ":"FAIL ")+name);
    }
    static void persistent(boolean value)throws Exception {
        Field f=OverlayGuard.class.getDeclaredField("persistent"); f.setAccessible(true); f.set(null,value);
    }
    static boolean swap(Object s,String side,String type,String other,String kind) {
        return BranchFisheyeHook.assignPair(s,side,type,other,kind);
    }
    static ViewProfile down(ViewProfile v) {
        return new ViewGesture.Limits(v,true,800,v.raw()?450:502,240).drag(v,true,0,.05,1);
    }
    static DisplayPolicy poll(String dump,int gear) {
        DisplayPolicy p=OverlayGuard.signals=new DisplayPolicy(100);
        p.vehicleStart(9700);
        p.vehicleReply(dump,9750);
        if(gear>0) p.gearSample(gear,false,9750);
        // Stock SignalGate failed to decode a component on this pass.
        p.focusSample(false,false,9750);
        p.vehicleFinish(9760);
        p.lamp(true,false,9900);
        p.lamp(false,false,9900);
        return p;
    }
    static void timeouts() {
        String focus="  mCurrentFocus = Window{ab12 u0 nav.pkg/.Map}";
        String activity="mResumedActivity: ActivityRecord{a u0 nav.pkg/.Map t4}";
        DisplayPolicy p=poll(focus,4);
        check("spaced focus with valid gear: "+OverlayGuard.status(),"信号正常".equals(OverlayGuard.status()));
        p=poll(activity,1);
        check("resumed activity only: "+OverlayGuard.status(),"信号正常".equals(OverlayGuard.status()));
        check("activity sample labelled",OverlayGuard.report().contains("活动记录"));
        p.vehicleStart(9950);
        p.vehicleReply("mCurrentFocus=null",9951);
        p.focusSample(false,false,9952);
        p.vehicleFinish(9953);
        check("bad reply never refreshes focus",p.focusAt==9750);
        check("unrefreshed activity still expires",DisplayPolicy.STALE.equals(p.reason(13001,true)));
        for(String dump:new String[]{"mCurrentFocus=null","mCurrentFocus = Window{aa u0 StatusBar}",
                "mResumedActivity: null","mCurrentFocus=null\n"+activity,"","mResumedActivity: ActivityRecord{ab u0 nav.pkg/",
                activity+"\n"+activity.replace("nav.pkg","other.pkg")}) {
            p=poll(dump,4);
            check("missing or ambiguous focus stays blocked "+dump,DisplayPolicy.STALE.equals(p.reason(10000,true)));
        }
        p=poll(focus,0);
        check("no synthetic gear",DisplayPolicy.STALE.equals(p.reason(10000,true)));
        check("missing gear diagnostic",OverlayGuard.report().contains("超时来源  挡位\n"));
        p.gearSample(1,true,9990);
        check("valid fallback gear reported",OverlayGuard.report().contains("灯路挡位 10 ms")
                && !OverlayGuard.report().contains("超时来源"));
        poll("",4);
        check("missing focus diagnostic",OverlayGuard.report().contains("超时来源  前台窗口"));
        poll("",0);
        check("both missing diagnostic",OverlayGuard.report().contains("超时来源  挡位和前台窗口"));
        p=poll(focus,3);
        check("R wins",DisplayPolicy.R.equals(p.reason(10000,true)));
        p=poll(focus+"\n"+activity.replace("nav.pkg","com.xiaopeng.xmart.camera"),4);
        check("split camera wins",DisplayPolicy.FACTORY.equals(p.reason(10000,true)));
    }
    static DewarpGles.Lens lens(String name)throws Exception {
        Field f=DewarpGles.class.getDeclaredField(name);
        f.setAccessible(true);
        return (DewarpGles.Lens)f.get(null);
    }
    static void projectionTicks(boolean upper)throws Exception {
        check("guard rejects missing and invalid side",!BranchFisheyeHook.isSide(null)
                && !BranchFisheyeHook.isSide("") && !BranchFisheyeHook.isSide("BOTH")
                && BranchFisheyeHook.isSide("RIGHT") && BranchFisheyeHook.isSide("LEFT"));
        Class<?> sp=android.content.SharedPreferences.class;
        android.content.SharedPreferences prefs=(android.content.SharedPreferences)Proxy.newProxyInstance(
            sp.getClassLoader(),new Class<?>[]{sp},(o,m,a)->{
                if("getBoolean".equals(m.getName()) && "avm_sides_upper".equals(a[0]))return upper;
                if("contains".equals(m.getName()))return false;
                if("getInt".equals(m.getName())&&a[0].toString().endsWith("preset"))return ViewProfile.ROAD;
                return a[1];
            });
        DewarpGles.configure(true,3,"LEFT","RIGHT",prefs,false);
        DewarpGles.Lens left=lens("primary"),right=lens("secondary");
        SideRow expected=upper?SideRow.UPPER:SideRow.LOWER;
        check("two physical sides on requested row",left.row==expected && right.row==expected
                && left.side==1 && right.side==2);
        check("two projected outputs",left.road!=null&&right.road!=null&&left.strength>0&&right.strength>0);
        DewarpGles.configure(true,3,null,"RIGHT",prefs,false);
        check("tick missing P must not expose wide raw frame",lens("primary")==left);
        DewarpGles.configure(true,3,"LEFT",null,prefs,false);
        check("tick missing S must not expose wide raw frame",lens("secondary")==right);
        check("each missed direction counted once","1 次 / 1 次".equals(DewarpGles.holds()));
        DewarpGles.hidden("P");
        DewarpGles.configure(true,3,null,"RIGHT",prefs,false);
        check("hidden P stays clear, S remains projected",lens("primary")==null&&lens("secondary")==right);
        DewarpGles.configure(true,3,"RIGHT","LEFT",prefs,false);
        check("confirmed switch updates immediately",lens("primary")==right&&lens("secondary")==left);
        DewarpGles.configure(true,0,"LEFT",null,prefs,false);
        check("raw capture still disables correction",lens("primary").strength==0&&lens("secondary")==null);
        DewarpGles.configure(true,3,"LEFT","RIGHT",prefs,false);
        DewarpGles.resetSlots();
        DewarpGles.configure(true,3,null,null,prefs,false);
        check("no carry between connections",lens("primary")==null&&lens("secondary")==null
                && "0 次 / 0 次".equals(DewarpGles.holds()));
        DewarpGles.configure(true,3,"LEFT","RIGHT",prefs,false);
        DewarpGles.configure(false,0,null,null,prefs,false);
        check("explicit off clears projection",lens("primary")==null&&lens("secondary")==null);
        DewarpGles.configure(true,3,"RIGHT","LEFT",prefs,true);
        check("mixed slots on requested row",lens("primary").row==expected && lens("secondary").row==expected
                && lens("primary").side==2 && lens("secondary").side==1);
    }
    public static void main(String[] args)throws Exception {
        // One fresh process per camera arrangement. Run the same policy fixtures
        // with both slots configured, including the turn + warning assignment.
        projectionTicks(args.length>0 && "upper".equals(args[0]));
        timeouts();
        PolicyChecks.main(new String[0]);
        ParkingChecks.main(new String[0]);
        FieldRegression s=new FieldRegression();
        persistent(true);
        check("persistent L/R: right indicator must not exchange feeds",
            !swap(s,"LEFT","WARN","RIGHT","WARN")&&!swap(s,"LEFT","WARN","RIGHT","TURN"));
        check("reverse event order keeps L on P",swap(s,"RIGHT","TURN","LEFT","WARN")
                &&swap(s,"RIGHT","WARN","LEFT","TURN"));
        persistent(false);
        for(String side:new String[]{"LEFT","RIGHT"}) {
            String other=side.equals("LEFT")?"RIGHT":"LEFT";
            check("normal turn + warning", !swap(s,side,"TURN",other,"WARN"));
            check("direct warning handoff",swap(s,other,"WARN",null,null));
            swap(s,null,null,null,null);
            check("warning arrived first",swap(s,other,"WARN",side,"TURN"));
            check("both warnings still active, reversed order must retain "+other+" as secondary",
                swap(s,other,"WARN",side,"WARN"));
            check("turn ended: "+other+" remains secondary over repeated ticks",
                swap(s,other,"WARN",null,null)&&swap(s,other,"WARN",null,null));
            swap(s,null,null,null,null);
            check("fresh single warning is primary",!swap(s,other,"WARN",null,null));
        }
        for(ViewProfile v:new ViewProfile[]{ViewProfile.preset(6,true),ViewProfile.preset(5,false),ViewProfile.raw(0,380)}) {
            ViewProfile w=down(v);
            check("vertical pan family "+v.family(),w.y<v.y && w.rotation==v.rotation);
        }
        DisplayPolicy p=OverlayGuard.signals=new DisplayPolicy(100);
        p.gear=1;p.gearAt=p.focusAt=9999;
        p.lamp(true,true,9900);
        check("working left turn, right sample missing: "+OverlayGuard.status(),
            OverlayGuard.allowTurn("LEFT")&&!OverlayGuard.allowTurn("RIGHT")&&"右灯待确认".equals(OverlayGuard.status()));
        p.leftAt=0;
        check("stale pair cannot turn",!OverlayGuard.allowTurn("LEFT")&&!OverlayGuard.allowTurn("RIGHT")
             &&"灯光异常".equals(OverlayGuard.status()));
        p.lamp(false,true,9999);
        check("only right fresh","左灯待确认".equals(OverlayGuard.status()));
        p.lamp(true,false,9999);
        p.lamp(false,false,9999);
        check("both lamps", "信号正常".equals(OverlayGuard.status()));
        // IMG_9633: P and focus updated 256ms ago. Neither lamp has a first sample.
        p=OverlayGuard.signals=new DisplayPolicy(100);
        p.gear=4;p.gearAt=p.focusAt=9744;
        String gear="lastEvent: Property=VCU_CURRENT_GEARLEV value=4";
        p.startLamps();p.lampReply(gear,9744);p.lampPoll.finish();
        check("P, gear-only reply, both lamps never seen: "+OverlayGuard.status(),
            "灯光待确认".equals(OverlayGuard.status()) && !OverlayGuard.allowTurn("LEFT")
            && !OverlayGuard.allowTurn("RIGHT"));
        check("distinguish missing events in report",OverlayGuard.report().contains("未返回左右灯记录"));
        p.startLamps();p.lampReply(gear+"\nlastEvent: Property=BCM_LTURNLAMP_ST status=UNAVAILABLE value=0",9800);
        p.lampPoll.finish();
        check("unavailable event not a normal wait","灯光异常".equals(OverlayGuard.status()));
        p.lamp(true,true,9900);
        check("first turn recovers",OverlayGuard.allowTurn("LEFT")&&"右灯待确认".equals(OverlayGuard.status()));
        p.leftAt=2000;
        p.startLamps();p.lampReply(gear,9970);p.lampPoll.finish();
        check("expired lamp still abnormal","灯光异常".equals(OverlayGuard.status()));
        for(int i=0;i<3;i++){p.startLamps();p.lampReply(null,9999);p.lampPoll.finish();}
        check("failed queries win",OverlayGuard.ADB_ERROR.equals(OverlayGuard.status()));
        for(String side:new String[]{"L","R"}) {
            String line="lastEvent: Property = BCM_"+side+"TURNLAMP_ST value = 0";
            check("current spaced "+side+" off sample",OverlayGuard.signalPattern().matcher(line).find());
            check("reject bad "+side+" data",!OverlayGuard.signalPattern().matcher(line+" ERROR").find()
                 &&!OverlayGuard.signalPattern().matcher(line.replace(" = 0"," =\n0")).find());
        }
        LivePreview.bind(s);
        for(int gearValue:new int[]{1,2,4,3}) {
            p=OverlayGuard.signals=new DisplayPolicy(100);
            p.gear=gearValue; p.gearAt=p.focusAt=9999;
            check("preview admission "+("?DNRP".charAt(gearValue)),(LivePreview.unavailable()==null)==(gearValue!=3));
        }
        p.gear=4;
        previewFrames();
        try {new LivePreview(reason->{throw new AssertionError(reason);}).start();throw new AssertionError("no watchdog");}
        catch(Handler.BeforeCamera expected) {check("healthy preview must not have unconditional expiry ("+Handler.longest+"ms)", Handler.longest==3000);}
        if(failures!=0) throw new AssertionError(failures+" regressions");
    }
    static Field field(Class<?> type,String name)throws Exception {
        Field f=type.getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }
    // Feed the real TextureView callbacks without opening Camera2 or an Android window.
    static void previewFrames()throws Exception {
        LivePreview preview=new LivePreview(reason->{},new android.view.TextureView[2]);
        Field current=field(LivePreview.class,"current");
        Object[] feeds=(Object[])field(LivePreview.class,"feeds").get(preview);
        android.graphics.SurfaceTexture surface=new android.graphics.SurfaceTexture(1);
        android.view.TextureView.SurfaceTextureListener left=(android.view.TextureView.SurfaceTextureListener)feeds[0];
        android.view.TextureView.SurfaceTextureListener right=(android.view.TextureView.SurfaceTextureListener)feeds[1];
        current.set(null,preview);
        field(LivePreview.class,"attached").setBoolean(preview,true);
        field(feeds[0].getClass(),"texture").set(feeds[0],surface);
        field(feeds[1].getClass(),"texture").set(feeds[1],surface);
        java.util.List<String> events=new java.util.ArrayList<>();
        preview.onStatus((index,status)->events.add(index+" "+status));
        try {
            check("first frame pending",preview.status(0)==PreviewStatus.CONNECTING);
            left.onSurfaceTextureUpdated(new android.graphics.SurfaceTexture(2));
            check("wrong texture ignored",events.isEmpty());
            left.onSurfaceTextureUpdated(surface);
            check("timestamp zero is not a frame",events.isEmpty());
            surface.stamp=1234;
            left.onSurfaceTextureUpdated(surface);
            left.onSurfaceTextureUpdated(surface);
            check("only fresh left uncovered",preview.status(0)==PreviewStatus.LIVE &&
                    preview.status(1)==PreviewStatus.CONNECTING && events.size()==1);
            android.os.SystemClock.now+=750;
            right.onSurfaceTextureUpdated(surface);
            left.onSurfaceTextureUpdated(surface);
            ((Runnable)feeds[0]).run();
            check("duplicate timestamp cannot keep left live while right updates",preview.status(0)==PreviewStatus.STALLED &&
                    preview.status(1)==PreviewStatus.LIVE);
            surface.stamp++;
            left.onSurfaceTextureUpdated(surface);
            check("recovered left",preview.status(0)==PreviewStatus.LIVE && events.size()==4);
            android.os.SystemClock.now+=800;
            ((Runnable)feeds[0]).run();
            current.set(null,null);
            surface.stamp++;
            left.onSurfaceTextureUpdated(surface);
            ((Runnable)feeds[1]).run();
            check("late frame and timer ignored",preview.status(0)==PreviewStatus.STALLED && events.size()==5);
        } finally {
            android.os.SystemClock.now=10000;
            current.set(null,null);
        }
    }
}
