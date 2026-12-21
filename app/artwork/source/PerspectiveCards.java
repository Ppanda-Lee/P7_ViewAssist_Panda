import java.awt.*;
import java.awt.geom.*;
import java.awt.image.BufferedImage;
import java.io.File;
import javax.imageio.ImageIO;

// Render static settings cards in the original 488 x 142 logical coordinate system.
class PerspectiveCards {
    static final int SCALE=2, SUPERSAMPLE=8;
    public static void main(String[] args)throws Exception {
        BufferedImage car=ImageIO.read(new File("P7_2020_Silver.png"));
        for(boolean left : new boolean[]{true,false}){
            BufferedImage canvas=new BufferedImage(488*SUPERSAMPLE,142*SUPERSAMPLE,BufferedImage.TYPE_INT_ARGB_PRE);
            Graphics2D g=canvas.createGraphics();
            g.setRenderingHint(RenderingHints.KEY_ANTIALIASING,RenderingHints.VALUE_ANTIALIAS_ON);
            g.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BICUBIC);
            g.scale(SUPERSAMPLE,SUPERSAMPLE);
            AffineTransform fixed=g.getTransform();
            if(!left) {g.translate(0,142);g.scale(1,-1);}
            g.setColor(new Color(0x353a40));
            g.fill(new Rectangle2D.Double(40,14,408,2));
            g.fill(new Rectangle2D.Double(40,132,408,2));
            g.setColor(new Color(0x525960));
            for(int x=42;x<440;x+=61)g.fillRect(x,62,33,2);
            Path2D view=new Path2D.Double();
            view.moveTo(346,63);view.lineTo(67,6);view.curveTo(49,21,50,46,58,63);view.closePath();
            g.setPaint(new GradientPaint(52,0,new Color(0x143129),346,0,new Color(0x0b966f)));
            g.fill(view);
            g.setColor(new Color(0x247e64));g.setStroke(new BasicStroke(1.5f));
            g.draw(new Line2D.Double(67,6,346,63));
            // The car always faces right. Both mirror centers meet the view origin.
            g.setTransform(fixed);
            double scale=148.0/1676.0;
            AffineTransform placement=AffineTransform.getTranslateInstance(346-1246*scale,(left?97:45)-396*scale);
            placement.scale(scale,scale);
            g.drawImage(car,placement,null);
            int y=left?63:79;
            g.setColor(new Color(0x125b48));g.fillOval(339,y-7,14,14);
            g.setColor(new Color(0x7cf7c4));g.fillOval(342,y-4,8,8);
            g.dispose();
            for(int size=SUPERSAMPLE/2;size>=SCALE;size/=2) {
                BufferedImage target=new BufferedImage(488*size,142*size,BufferedImage.TYPE_INT_ARGB_PRE);
                Graphics2D draw=target.createGraphics();
                draw.setRenderingHint(RenderingHints.KEY_INTERPOLATION,RenderingHints.VALUE_INTERPOLATION_BILINEAR);
                draw.drawImage(canvas,0,0,target.getWidth(),target.getHeight(),null);
                draw.dispose();
                canvas=target;
            }
            ImageIO.write(canvas,"png",new File(left?"p7-left.png":"p7-right.png"));
        }
    }
}
