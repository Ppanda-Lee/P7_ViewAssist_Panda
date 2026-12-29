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
    public static void main(String[] args)throws Exception {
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
        try {new LivePreview(reason->{throw new AssertionError(reason);}).start();throw new AssertionError("no watchdog");}
        catch(Handler.BeforeCamera expected) {check("healthy preview must not have unconditional expiry ("+Handler.longest+"ms)", Handler.longest==3000);}
        if(failures!=0) throw new AssertionError(failures+" regressions");
    }
}
