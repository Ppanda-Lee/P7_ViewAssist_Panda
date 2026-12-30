package android.os;
public class Handler {
    public Handler(Looper l){}
    public static final class BeforeCamera extends Error {}
    public static long longest;
    public void removeCallbacks(Runnable r) {}
    public boolean postDelayed(Runnable r,long delay) {
        longest=Math.max(longest,delay);
        if(delay==3000) throw new BeforeCamera();
        return true;
    }
}
