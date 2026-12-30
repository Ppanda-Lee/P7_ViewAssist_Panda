package android.graphics;
/** Identity only. The host harness never opens a GPU context. */
public class SurfaceTexture {
    public long stamp;
    public long getTimestamp(){return stamp;}
    public SurfaceTexture(int id) {}
}
