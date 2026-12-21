package com.p7.addons;

import java.util.ArrayDeque;

/** A sample starts at the decoded lamp callback, never at the physical stalk. */
final class FrameTiming {
    private long event, queue, assigned, opening, opened, input, swap;
    private String direction, target;
    private final ArrayDeque<String> recent = new ArrayDeque<>();
    private static final long DEADLINE = 5000;

    synchronized void signal(String side,boolean on,long t) {
        direction = on && ("LEFT".equals(side) || "RIGHT".equals(side)) ? side : null;
        target = null;
        event = t;
        queue = assigned = opening = opened = input = swap = 0;
    }
    synchronized void dequeue(String side,long t) {
        if (direction != null && direction.equals(side) && t>=event) queue=t;
    }
    synchronized void assign(String slot,String side,long t) {
        if (!active(t) || queue==0 || !direction.equals(side)) return;
        if (target!=null && target.equals(slot)) return;
        target=slot;
        assigned=t;
        input=swap=0;
    }
    synchronized boolean active(long t) {
        return direction!=null && t>=event && t-event<=DEADLINE;
    }
    synchronized void opening(long t) {
        if (active(t) && assigned>0 && opening==0) opening=t;
    }
    synchronized void opened(long t) {
        if (active(t) && opening>0 && opened==0) opened=t;
    }
    synchronized void input(long t) {
        if (active(t) && assigned>0 && input==0 && t>=assigned) input=t;
    }
    synchronized void swap(String key,long t) {
        if (active(t) && target!=null && target.equals(key) && swap==0 && t>=assigned) swap=t;
    }
    private String offset(long value) { return value==0 ? "—" : String.valueOf(value-event); }
    synchronized void frame(String key,long t) {
        if (!active(t) || target==null || !target.equals(key) || t<assigned) return;
        String label="LEFT".equals(direction)?"左":"右";
        String result=label+" "+target+"   "+(t-event)+" ms    "+offset(queue)+" / "+offset(assigned)
                +" / "+offset(opened)+" / "+offset(input)+" / "+offset(swap);
        recent.addFirst(result);
        while (recent.size()>5) recent.removeLast();
        direction=null;
    }
    synchronized String report() {
        if (recent.isEmpty()) return "尚无单侧打灯记录";
        StringBuilder b = new StringBuilder("方向  窗口  首次更新    主线程 / 分窗 / 开相机完成 / 输入 / 交换");
        for (String row : recent) b.append('\n').append(row);
        return b.toString();
    }
    synchronized void clear() { recent.clear(); direction=null; }
}
