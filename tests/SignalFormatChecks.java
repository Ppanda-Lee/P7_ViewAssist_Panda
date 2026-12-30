package com.p7.addons;

import java.nio.file.Files;
import java.nio.file.Path;
import java.util.ArrayList;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/** Exercise the filters actually emitted for the two vehicle channels. */
public class SignalFormatChecks {
    static final ArrayList<String> errors=new ArrayList<>();
    static void expect(boolean ok,String message) { if(!ok) errors.add(message); }

    static Pattern filter(String smali) {
        String prefix="dumpsys car_service | grep -E '";
        String code=smali.replace("\\'","'");
        int from=code.lastIndexOf(prefix);
        if(from<0) throw new AssertionError("missing query");
        from+=prefix.length();
        String expression=code.substring(from,code.indexOf('\'',from));
        // Match individual ASCII rows as grep -E does on the device.
        return Pattern.compile(expression.replace("[[:space:]]","[ \\t]"));
    }
    static String apply(Pattern pattern,String rows) {
        StringBuilder out=new StringBuilder();
        for(String row:rows.split("\n")) if(pattern.matcher(row).find()) out.append(row).append('\n');
        return out.toString();
    }
    static void check(String prop,String value,Pattern gate,Pattern monitor,String smali) {
        String fmt="Property"+prop+"... value"+value+"...";
        String event="lastEvent:\tProperty"+prop;
        String gear=event+"VCU_CURRENT_GEARLEV value"+value+"1";
        String lamp=event+"BCM_LTURNLAMP_ST value"+value+"1";
        String data=gear+"\n"+lamp+"\n"+event+"SRS_PSNGR_OCCUPANCY_ST value"+value+"1";
        String signals=apply(monitor,data);
        expect(DisplayPolicy.CURRENT_GEAR.matcher(signals).find() && signals.contains("BCM_LTURN"),"monitor "+fmt);
        String car=apply(gate,data);
        expect(DisplayPolicy.STOCK_GEAR.matcher(car).find(),"main gear "+fmt);
        expect(PassengerSeatPopup.parse(car)==1,"passenger "+fmt);
        for(String name:new String[]{"SCU_BSD_LEFT_WARNING","SCU_BSD_RIGHT_WARNING","SCU_DOW_LWARNING",
                "SCU_DOW_RWARNING","AVM_DISPLAY_MODE"}) {
            String line=smali.lines().filter(s->s.contains("const-string") && s.contains(name)
                    && !s.contains("grep")).findFirst().orElseThrow();
            Pattern decoder=Pattern.compile(line.substring(line.indexOf('"')+1,line.lastIndexOf('"')).replace("\\\\","\\"));
            for(String payload:new String[]{"value"+value+"1","int32Values: [ 1 ]"}) {
                String sample=event+name+" "+payload;
                Matcher m=decoder.matcher(apply(gate,sample));
                expect(m.find() && ("1".equals(m.group(1)) || "1".equals(m.group(2))),name+" "+fmt+" "+payload);
                expect(!decoder.matcher(sample+" status=UNAVAILABLE").find(),"unavailable "+name);
                expect(!decoder.matcher(event+name+" value =\n1").find(),"truncated "+name);
            }
        }
        ParkingChecks drive=new ParkingChecks();
        drive.poll(3,null,ParkingChecks.NAV,true);
        for(int j=0;j<10;j++) {
            drive.p.startLamps();
            drive.p.lampReply(signals,drive.t+100);
            String speed=ParkingChecks.speed(String.valueOf(14+j),201+j).replace("Property=","Property"+prop);
            String sample=apply(gate,data+"\n"+speed+"\n"+event+"AVM_DISPLAY_MODE value"+value+"21");
            Matcher current=DisplayPolicy.STOCK_GEAR.matcher(sample);
            drive.poll(current.find()?Integer.parseInt(current.group(1)):0,sample,ParkingChecks.NAV,true);
        }
        expect(drive.p.reason(drive.t,true).isEmpty(),"R -> D: "+drive.p.reason(drive.t,true)+" "+fmt);
        expect(drive.p.vehicleReport(drive.t).contains("全景模式 21"),"AVM "+fmt);
    }
    public static void main(String[] args) throws Exception {
        Path base=Path.of(System.getProperty("p7.smali")).resolve("com/xiaopeng/qa/camera");
        String smali=Files.readString(base.resolve("SignalGate.smali"));
        Pattern gate=filter(smali),monitor=filter(Files.readString(base.resolve("SignalMonitor.smali")));
        for(String eq:new String[]{"="," = ","\t=\t"}) check(eq,eq,gate,monitor,smali);
        check("="," = ",gate,monitor,smali);
        if(!errors.isEmpty()) throw new AssertionError(String.join("\n",errors));
        System.out.println("PASS: generated car filters, BSD, DOW, passenger, AVM, R -> D with spaced fields");
    }
}
