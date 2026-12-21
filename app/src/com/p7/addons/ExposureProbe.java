package com.p7.addons;

import android.hardware.camera2.CameraManager;
import android.hardware.camera2.CameraCharacteristics;
import android.util.Range;
import android.util.Rational;

/** Metadata only, on the camera already selected by the branch. Never
 * open an extra device or change a capture request on the shared feed. */
public final class ExposureProbe {
    private static String selected;
    private static volatile String status="曝光补偿 · 等待相机开启";
    static String report() { return status; }
    public static synchronized void inspect(CameraManager manager,String id) {
        if(id==null || id.equals(selected)) return;
        selected=id;
        status="曝光补偿 · 查询中";
        try {
            new Thread(()->{
                String result;
                try {
                    CameraCharacteristics c=manager.getCameraCharacteristics(id);
                    Range<Integer> r=c.get(CameraCharacteristics.CONTROL_AE_COMPENSATION_RANGE);
                    Rational step=c.get(CameraCharacteristics.CONTROL_AE_COMPENSATION_STEP);
                    if(r==null) result="未报告范围";
                    else if(r.getLower()==0 && r.getUpper()==0) result="不支持";
                    else result=r.getLower()+" 至 "+r.getUpper()+" 档，每档 "+
                            (step==null?"未知":step+" EV")+"，分路控制未确认";
                } catch(Exception e) { result="无法读取"; }
                synchronized(ExposureProbe.class) {
                    if(id.equals(selected)) status="曝光补偿 · "+result+"（仅读取）";
                }
            },"P7-AE-Info").start();
        } catch(RuntimeException e) { status="曝光补偿 · 查询未启动"; }
    }
}
