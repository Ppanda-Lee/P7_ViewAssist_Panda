package com.p7.addons;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.HashMap;
import java.util.Map;

/** Check the editor and service code emitted into the actual APK build. */
public final class FreePositionChecks {
    static String method(String source,String signature) {
        int i=source.indexOf(".method "+signature);
        if(i<0) throw new AssertionError(signature);
        return source.substring(i,source.indexOf(".end method",i));
    }
    static void require(boolean ok,String msg) { if(!ok) throw new AssertionError(msg); }
    static String writtenKey(String save,String slot,String side,String suffix) {
        String before=save.substring(0,save.indexOf("\""+suffix+"\""));
        boolean perSide=before.lastIndexOf("->bsdPrefix:")>before.lastIndexOf("->geoPrefix:");
        return slot+(perSide?side:"")+suffix;
    }
    public static void main(String[] args) throws Exception {
        Path dir=Path.of(System.getProperty("p7.smali"),"com/xiaopeng/qa/camera");
        String service=Files.readString(dir.resolve("CameraOverlayService.smali"));
        String editor=Files.readString(dir.resolve("CameraOverlayService$BsdEditWindow.smali"));
        String drag=Files.readString(dir.resolve("CameraOverlayService$BsdEditWindow$4.smali"));
        String save=method(editor,"saveConfigInternal()V");
        String read=method(service,"private readSlotGeo(");
        Map<String,Integer> prefs=new HashMap<>();
        for(String slot:new String[]{"pa_","pb_"}) {
            for(String field:new String[]{"overlay_pos_x","overlay_pos_y","overlay_pos_recorded","last_pos_x","last_pos_y"}) {
                String left=writtenKey(save,slot,"l_",field),right=writtenKey(save,slot,"r_",field);
                prefs.put(left,120);
                prefs.put(right,980);
                require(prefs.get(left)==120,"saving right at 980 overwrote left at 120 via "+right);
                prefs.put(left,260);
                require(prefs.get(right)==980,"left overwrote right via "+left);
                require(left.equals(slot+"l_"+field)&&right.equals(slot+"r_"+field),"position key");
            }
            for(String size:new String[]{"overlay_w","overlay_h"})
                require(writtenKey(save,slot,"l_",size).equals(slot+size),"keep existing size "+size);
        }
        require(read.contains("->slotEditSide:") && read.contains("->slotEditActive:") &&
                read.contains("->slotPSide:") && read.contains("->slotSSide:") &&
                read.indexOf("FreePosition;->readPrefix")>read.indexOf("\"overlay_h\"") &&
                read.indexOf("FreePosition;->readPrefix")<read.indexOf("\"overlay_pos_recorded\""),"editor and turn must read selected side");
        require(!drag.substring(0,drag.indexOf("->apply()V")).contains("->geoPrefix:"),"drag overwrites fallback");
        require(method(service,"private resetSlotGeometryInternal(").contains("FreePosition;->reset"),"reset all four positions");
        for(String source:new String[]{service,Files.readString(dir.resolve("CameraOverlayService$19.smali"))})
            require(!source.contains("\"pa_overlay_pos_")&&!source.contains("\"pa_last_pos_"),"legacy drag writes shared position");
        System.out.println("PASS free layout: four positions, both save orders, size, drag, turn, reset");
    }
}
