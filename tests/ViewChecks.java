package com.p7.addons;

/** Host-side checks. No camera, vehicle, Android runtime or signing required. */
public final class ViewChecks {
    private static void check(boolean condition, String message) {
        if (!condition) throw new AssertionError(message);
    }

    private static void checkCrop(boolean wide, boolean left, boolean mirror) {
        int w = SideView.width(wide, 2400, 1200, false);
        int h = (int) Math.round(w / SideView.aspect(wide));
        check(w == (wide ? 826 : 1000) && h == (wide ? 518 : 631), "size");
        SideView crop = new SideView(wide, left, w, h);
        float[] m = crop.matrix(mirror);
        double a = m[0] * w / 1280., b = m[1] * h / 720.;
        double c = m[3] * w / 1280., d = m[4] * h / 720.;
        double det = a*d - b*c;
        check((det < 0) == mirror, "mirror");
        check(Math.abs(a*a + c*c - b*b - d*d) < 0.00001, "unequal scale");
        check(Math.abs(a*b + c*d) < 0.00001, "skew");
        check(Math.abs(a*crop.cx + b*crop.cy + m[2] - w*.5) < .001, "centre X");
        check(Math.abs(c*crop.cx + d*crop.cy + m[5] - h*.5) < .001, "centre Y");
        double lens = left ? 320 : 960;
        double margin = 640;
        for (int y = 0; y <= h; y++) for (int x = 0; x <= w; x++) {
            double dx = x - m[2], dy = y - m[5];
            double u = (d*dx - b*dy)/det - lens;
            double v = (a*dy - c*dx)/det - 540;
            double r2 = (u*u + v*v) / (360*360);
            for (int level = 0; level <= 3; level++) {
                double k = 1 - .07 * level * r2;
                margin = Math.min(margin, Math.min(320 - Math.abs(u*k), 180 - Math.abs(v*k)));
            }
        }
        check(margin > (wide ? 6 : 1), "crossed quadrant, margin " + margin);
        if (left && !mirror) System.out.printf("%s: %d x %d, min margin %.2f px%n",
                wide ? "Wide" : "Classic", w, h, margin);
    }

    private static void checkPlacement() {
        check(!SideView.separatePosition(true,"P") && !SideView.separatePosition(false,"P")
                && SideView.separatePosition(true,"S"), "primary anchor");
        check(SideView.position(true,false,true).equals(SideView.position(true,false,false)), "sync");
        check(!SideView.position(false,false,true).equals(SideView.position(false,false,false)), "independent");
        check(!SideView.position(true,true,true).equals(SideView.position(true,false,true)), "single/dual");
        for (int screen : new int[]{826, 1280, 1440, 2400}) {
            for (boolean wide : new boolean[]{true,false}) {
                int w = SideView.width(wide, screen, 1080, true);
                int l = SideView.clampX(4000,screen,w,true,true);
                int r = SideView.clampX(-100,screen,w,false,true);
                check(l >= 0 && r+w <= screen && r-l-w >= SideView.GAP, "dual overlap");
            }
        }
    }

    private static void checkDewarp() {
        String[] sides = {null,"LEFT","RIGHT"};
        for (int p=0;p<3;p++) for (int s=0;s<3;s++) for (int level=0;level<=3;level++) {
            int mask = DewarpGles.encode(31,true,level,sides[p],sides[s]);
            check(DewarpGles.slot(mask,"P") == (level == 0 ? 0 : p), "primary lens");
            check(DewarpGles.slot(mask,"S") == (level == 0 ? 0 : s), "secondary lens");
            check(DewarpGles.slot(mask,"edit") == 0, "unrelated output");
            check((mask & 3) == ((p | s) == 0 ? 0 : level), "level");
            check(DewarpGles.encode(33,true,level,sides[p],sides[s]) == 0, "double correction");
            check(DewarpGles.encode(31,false,level,sides[p],sides[s]) == 0, "manual view");
        }
    }

    private static void checkNight() {
        int[] hist = new int[256];
        hist[20] = 980; hist[235] = 19; hist[255] = 1;
        BrightnessAlgorithm.Sample scene = BrightnessAlgorithm.analyze(hist, 1000);
        check(scene.p99 == 235 && scene.p25 == 20 && scene.highPercent == 2, "histogram");
        BrightnessAlgorithm.GainLift gain = BrightnessAlgorithm.compute(scene,true,0);
        float[] m = BrightnessAlgorithm.colorMatrix(gain);
        float slope = m[0]+m[1]+m[2];
        check(slope * 235 + m[4] <= 248.01, "clipped neutral highlight");
        check(slope * 20 + m[4] > 20, "lost shadow lift");
        System.out.printf("Night neutral: 20 -> %.1f, 235 -> %.1f%n", slope*20+m[4], slope*235+m[4]);
        hist[20] = 1000; hist[235] = hist[255] = 0;
        check(BrightnessAlgorithm.compute(BrightnessAlgorithm.analyze(hist,1000),true,0).gain == 1.3f,
                "dark scene should keep original gain");
    }

    private static void checkMirroring() {
        int[] pixels=new int[1280*720];
        for(int i=0;i<pixels.length;i++) pixels[i]=i;
        for (boolean left : new boolean[]{false,true}) {
            double[] baseline=left?new double[]{16.15,9,12.5,10,0,16.15,21.5}
                    :new double[]{-16.15,-10,-12.5,-10,0,-16.15,-22};
            for (int i=0;i<baseline.length;i++) if (i!=ViewProfile.CUSTOM) {
                ViewProfile calibrated=ViewProfile.preset(i,left);
                check(Math.abs(calibrated.degrees(left)-baseline[i]+(left?1.5:0))<1e-6,"mirror roll "+i);
            }
            ViewProfile balanced=ViewProfile.preset(1,left);
            check(balanced.rotation==(left?75:-100) && balanced.y==-14,"balanced angle/height");
            check(balanced.asCustom().rotation==balanced.rotation,"draft rotation");
            for (int preset=0; preset<ViewProfile.NAMES.length; preset++) {
                ViewProfile profile = preset==4 ? new ViewProfile(4,87,-19,256,323,32) : ViewProfile.preset(preset,left);
                int w = profile.wide()?826:1000, h = profile.wide()?518:631;
                SideView crop = new SideView(profile,left,w,h);
                float[] a=crop.matrix(false), b=crop.matrix(true);
                check(a[0]==-b[0] && a[1]==-b[1] && Math.abs(a[2]+b[2]-w)<.001,"horizontal flip");
                check(a[3]==b[3] && a[4]==b[4] && a[5]==b[5],"vertical unchanged");
                for(int level=0;level<=3;level++) for(int y=0;y<=16;y++) for(int x=0;x<=32;x++) {
                    int strength=profile.strength(level);
                    check(crop.sample(pixels,left,false,strength,x/32.,y/16.)==
                            crop.sample(pixels,left,true,strength,1-x/32.,y/16.),"mirror framing");
                }
            }
        }
        for (boolean fish : new boolean[]{false,true}) for (boolean mirror : new boolean[]{false,true})
            for (boolean left : new boolean[]{false,true}) {
                float scale = SideView.warningScale(fish,mirror);
                float offset = SideView.warningOffset(left,scale);
                float outer = offset + scale * (left?0:1);
                float inner = offset + scale * (left?.11f:.89f);
                boolean showLeft = left ^ (fish && mirror);
                check(Math.abs(outer-(showLeft?0:1))<.0001, "warning edge");
                check(Math.abs(inner-outer - (showLeft?1:-1)*(fish?.08:.11))<.0001, "glow coverage");
            }
        System.out.println("PASS: mirror-only flip, independent angles, BSD edges");
    }

    private static void checkDaylight() {
        int[] hist = new int[256];
        hist[60] = 300; hist[110] = 600; hist[235] = 100;
        BrightnessAlgorithm.Sample s = BrightnessAlgorithm.analyze(hist,1000);
        float[] m = BrightnessAlgorithm.colorMatrix(BrightnessAlgorithm.compute(s,false,1));
        float slope = m[0]+m[1]+m[2];
        check(slope*60 + m[4] >= 74, "daytime shadows");
        check(slope*235 + m[4] <= 248.01, "daytime clipping");
        float prev=0;
        for (int level=1;level<=3;level++) {
            float[] day=BrightnessAlgorithm.colorMatrix(BrightnessAlgorithm.compute(s,false,1,level));
            float gain=day[0]+day[1]+day[2], mid=gain*110+day[4];
            check(mid>prev && gain*235+day[4]<=248.01,"cloudy levels and ceiling");
            prev=mid;
            int[] px=new int[1000];
            for(int i=0;i<px.length;i++)px[i]=i<300?0xff3c3c3c:i<900?0xff6e6e6e:0xffebebeb;
            BrightnessAlgorithm.preview(px,false,level);
            check(Math.abs((px[450]&255)-mid)<1.5 && (px[950]&255)<=248,"still preview");
        }
        int[] dark={0xff000000};
        BrightnessAlgorithm.preview(dark,true,3);
        check(dark[0]==0xff000000,"empty frame");
        check(java.util.Arrays.equals(BrightnessAlgorithm.colorMatrix(BrightnessAlgorithm.compute(s,true,1,1)),
                BrightnessAlgorithm.colorMatrix(BrightnessAlgorithm.compute(s,true,1,3))),"night mode unchanged");
        System.out.printf("Cloudy neutral: 60 -> %.1f, 235 -> %.1f%n", slope*60+m[4], slope*235+m[4]);
    }

    public static void main(String[] args) {
        checkMirroring();
        checkDaylight();
        for (int i=0; i<8; i++) checkCrop((i&1)!=0,(i&2)!=0,(i&4)!=0);
        int[] source = new int[1280*720];
        for(int row=360; row<720; row++) for(int col=0;col<1280;col++)
            source[row*1280+col] = col < 640 ? 1 : 2;
        for(boolean left : new boolean[]{false,true}) for(int angle=-350;angle<=350;angle+=5)
            for(int x : new int[]{-200,200}) for(int y : new int[]{-110,110})
                for(int preset=0;preset<ViewProfile.NAMES.length;preset++) {
                    ViewProfile p = preset == 4 ? new ViewProfile(4,x,y,angle,520,100)
                            : ViewProfile.preset(preset,left);
                    for (boolean mirror : new boolean[]{false,true}) {
                    SideView crop = new SideView(p,left,p.wide()?826:1000,p.wide()?518:631);
                    for(int corner=0;corner<4;corner++) for(int level=0;level<=3;level++) {
                        check(crop.sample(source,left,mirror,p.strength(level),corner&1,corner>>1)
                                == (left?1:2), "preview quadrant");
                    }
                    check(p.strength(0)==0,"master disable");
                    }
                }
        checkPlacement();
        checkDewarp();
        checkNight();
        System.out.println("PASS");
    }
}
