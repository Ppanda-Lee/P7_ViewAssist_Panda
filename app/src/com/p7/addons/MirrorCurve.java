package com.p7.addons;

// P2.2.1 left mirror only. Match the 826 x 518 mirrored calibration grid,
// before TextureView's optional reflection. All displacements are inverse samples.
final class MirrorCurve {
    private static double clamp(double t) { return Math.max(0,Math.min(1,t)); }
    private static double s(double v) { double t=clamp(v); return t*t*(3-2*t); }
    private static double ramp(double v) { double t=clamp(v); return t*t*t*(10+t*(-15+6*t)); }
    static double project(double u,double v) {
        if(Math.abs(u)>.5 || Math.abs(v)>=259./826) return v;
        double x=(.5-u)*826, y=259+v*826;
        double broad=(3.35*s((x-63)/210)*s((440-x)/181)-3.6*s((140-x)/120))*s((y-180)/166)*s((518-y)/116)
                +.7*s((x-402)/105)*s((598-x)/86)*s((y-138)/84)*s((370-y)/84);
        double delta=broad;
        if(x<172 && y>343) {
            double z=(x-85)/31;
            double near=s((172-x)/61)*s((y-343)/73)*s((518-y)/28)*
                    (2.15*s((y-451)/39)*s((52-x)/48)
                    -1.5*s((y-430)/26)*s((490-y)/22)*s((100-x)/41)*s((x-9)/35)
                    -.82*Math.exp(-z*z)*s((450-y)/26));
            double w=ramp((172-x)/80)*ramp((y-343)/60)*ramp((518-y)/40);
            delta+=near+w*(.04*(x-150)+.028*(y-413)+1.1-broad);
        }
        v=(y+delta-259)/826;
        double h=v*(826./259);
        return u>0?v*(1+.56*u*u*(1-h*h)):v;
    }
}
