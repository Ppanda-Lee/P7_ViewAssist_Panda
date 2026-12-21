package com.p7.addons;

import android.app.UiModeManager;
import android.content.res.Configuration;

import com.p7.addons.NightMode.Reading;

public final class NightModeChecks {
    private static void check(boolean pass, String label) {
        if (!pass) throw new AssertionError(label);
    }

    public static void main(String[] args) {
        NightMode.Resolver source=new NightMode.Resolver();
        int car=Configuration.UI_MODE_TYPE_CAR;
        int day=car | Configuration.UI_MODE_NIGHT_NO;
        int night=car | Configuration.UI_MODE_NIGHT_YES;
        check(source.current(car,0)==null,"no reading on startup");
        int auto=UiModeManager.MODE_NIGHT_AUTO;
        check(source.fallback(auto,true,12)==Reading.SUN_NIGHT,"solar before clock");
        check(source.fallback(auto,false,22)==Reading.SUN_DAY,"solar before clock");
        check(source.fallback(UiModeManager.MODE_NIGHT_NO,true,23)==Reading.FIXED_DAY,"explicit day");
        check(source.fallback(UiModeManager.MODE_NIGHT_YES,false,12)==Reading.FIXED_NIGHT,"explicit night");
        for (int h=0;h<24;h++)
            check(source.fallback(-1,null,h).night==(h<6 || h>=18),"clock "+h);

        // Same ongoing turn, including the preview and both display slots.
        for (int i=0;i<3;i++) {
            boolean expected=i==1;
            Reading actual=source.current(expected ? night : day,100+i*500);
            check(actual.night==expected && actual.source.equals("车机配置"),"effective mask "+i);
            boolean fixed=NightTone.enabled(1,actual.night,true);
            for (String slot:new String[]{"P","S","CE_EDIT_0","CE_EDIT_1"}) {
                boolean preview=slot.startsWith("CE_EDIT");
                check(NightTone.useShader(slot,fixed,false,preview)==expected,"fixed "+slot);
                check(!NightTone.useShader(slot,fixed,true,false),"raw "+slot);
                check(!NightTone.useShader(slot,NightTone.enabled(0,actual.night,true),false,preview),"off "+slot);
                check(!NightTone.useShader(slot,NightTone.enabled(1,actual.night,false),false,preview),"meter "+slot);
            }
        }
        check(source.current(0,1500)==Reading.DAY,"short gap holds day");
        check(source.current(night,1501)==Reading.NIGHT,"valid mask interrupts hold");
        check(source.current(0x30,3000)==Reading.NIGHT,"invalid mask holds night");
        check(source.current(car,3001)==null,"bounded gap then fallback");
        check(source.current(day,3002)==Reading.DAY,"restore immediately");
        System.out.println("NightModeChecks PASS");
    }
}
