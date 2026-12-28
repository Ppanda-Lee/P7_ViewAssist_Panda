package com.p7.addons;

public final class SettingsLayoutChecks {
    private static void check(boolean ok, String what, int width) {
        if (!ok) throw new AssertionError(what + " at " + width);
    }

    public static void main(String[] args) {
        for(int width:new int[]{480,826,1080,1280,1440,2400}) {
            float d=1.2f*Math.max(.95f,Math.min(1.25f,width/1.2f/900f));
            int heading=Math.round(74*d), divider=Math.max(1,Math.round(d)), gap=Math.round(10*d);
            int top=SettingsLayout.previewTop(heading,divider,gap);
            check(top>=SettingsLayout.SYSTEM_BAND,"preview heading under system controls",width);
            int first=top+heading+divider+gap;
            check(first>=SettingsLayout.SAFE_TOP && first<=220,"preview actions",width);
            check(1080-first-2*Math.round(52*d)-Math.round(12*d)>=680,"preview body",width);
        }
        // Screen coordinates include the car's 120 px launcher strip.
        SettingsLayout p7 = new SettingsLayout(1440);
        int last=1440,changes=0;
        for(int w:new int[]{0,1,1441,826,825,0,1440,2400,826}) {
            if(SettingsLayout.needsReflow(last,w,1080)){last=w;changes++;}
        }
        check(last==826 && changes==4 && !SettingsLayout.needsReflow(1440,826,0),"pane transitions",last);
        String history="";
        for(int i=1;i<=20;i++)history=SettingsLayout.addWindowEvent(history,"pane "+i);
        check(history.split("\n").length==12 && history.startsWith("pane 9\n") &&
                history.endsWith("pane 20"),"bounded window diagnostics",last);
        boolean[] seen=new boolean[5];
        for (int id : SettingsLayout.ORDER) {
            check(SettingsLayout.validTab(id)==id && !seen[id],"unique stable tab",1440);
            seen[id]=true;
        }
        for (boolean present : seen) check(present,"all 5 tabs reachable",1440);
        check(SettingsLayout.ORDER[4]==4 && SettingsLayout.TITLES[4].equals("软件更新"),"update tab",1440);
        check(SettingsLayout.validTab(-1)==0 && SettingsLayout.validTab(5)==0,"invalid page",1440);
        check(!SettingsLayout.updateBadge(20201,0) && !SettingsLayout.updateBadge(20201,20201)
                && SettingsLayout.updateBadge(20201,20202) && !SettingsLayout.updateBadge(20202,20201)
                && SettingsLayout.updateBadge(20202,20203) && !SettingsLayout.updateBadge(20203,20203),
                "badge after check, removed on upgrade",1440);
        for (boolean door : new boolean[]{false,true}) {
            for (boolean seat : new boolean[]{false,true}) {
                check(SettingsLayout.parkChecked(door,seat)==(door||seat),"P switch",1440);
                String note=SettingsLayout.parkNote(door,seat);
                check(note.contains("沿用旧设置")== (door!=seat),"mixed upgrade hint",1440);
                if(door!=seat) check(note.contains(door?"仅开门预警":"仅副驾有人"),"old trigger",1440);
            }
        }
        check(SettingsLayout.linkStatus(false,false,"已启动").equals("未运行"),"inactive",1440);
        check(SettingsLayout.linkStatus(false,true,"已启动").equals("启动中…"),"connecting",1440);
        check(SettingsLayout.linkStatus(true,true,"倒车让位").equals("倒车让位"),"yield",1440);
        check(SettingsLayout.SYSTEM_BAND >= 80 && SettingsLayout.HEADER_HEIGHT==224,"system strip",1440);
        check(p7.brandWidth==p7.navigation && p7.logo==76,"header alignment",1440);
        check(120 + p7.inset == 166 && p7.navigation - 2 * p7.inset == 319, "selection", 1440);
        check(p7.rowHeight == 107 && p7.rowGap == 16, "row spacing", 1440);
        check(120 + p7.inset + p7.labelInset == 266, "label", 1440);
        check(120 + p7.navigation == 531 && 1560 - p7.end == 1528, "content edges", 1440);
        check(p7.switchWidth == 100, "switch", 1440);
        check(p7.labelSize == 31 && p7.titleSize == 27 && p7.bodySize == 20, "type scale", 1440);
        check(!p7.singleColumn && new SettingsLayout(826).singleColumn, "split layout", 826);
        check(SettingsLayout.PANDA_URL.equals("https://github.com/Ppanda-Lee/P7_ViewAssist_Panda"), "project home",1440);
        check(SettingsLayout.DOWNLOAD_URL.equals("https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases"),
                "download destination",1440);
        check(SettingsLayout.SUPPORT.equals("技术支持：月光下一缕发丝&8295P车友们"),"support credit",1440);
        check(!p7.stackedCredits && p7.headerHeight==224 && p7.noteSize==15 && p7.urlSize==19 && p7.authorSize==20,"wide header",1440);
        check(new SettingsLayout(826).stackedCredits,"narrow header",826);
        check(ArrowStyle.center(826,true)==54 && ArrowStyle.center(826,false)==772,"arrows aligned with close center",826);
        check(ArrowStyle.fromBottom(518)==54,"lower center aligned with close",826);
        check(ArrowStyle.background(false)>>>24==153 && ArrowStyle.background(true)>>>24==77,"day/night opacity",826);
        for(int w=100;w<=2400;w++) {
            float left=ArrowStyle.center(w,true),right=ArrowStyle.center(w,false);
            check(left+right==w && left<=right && left>=ArrowStyle.WIDTH/2+8,"arrow symmetry and margin",w);
        }
        for (boolean night : new boolean[]{false, true}) {
            int green = SettingsLayout.permissionFill(night, true);
            check(((green >> 8) & 255) > ((green >> 16) & 255) && ((green >> 8) & 255) > (green & 255),
                    "granted background", 1440);
            check(green != SettingsLayout.permissionFill(night, false), "revoked background", 1440);
            for (String permission : new String[]{"悬浮窗", "相机"}) {
                String granted = SettingsLayout.permissionLabel(permission, true);
                String pending = SettingsLayout.permissionLabel(permission, false);
                check(granted.contains(permission + "已授权") && granted.startsWith("✓"), "granted label", 1440);
                check(pending.equals(permission + "：点此授权"), "pending label", 1440);
            }
        }
        for (int width = 720; width <= 2400; width++) {
            SettingsLayout m = new SettingsLayout(width);
            check(m.brandWidth-m.inset-m.logo-m.logoGap >= 120,"brand room",width);
            check(width-m.brandWidth-m.end >= 495,"credit width",width);
            int info=width-m.brandWidth-m.end;
            check(m.urlWidth>=m.urlSize*24 && m.urlSize>=14,"full HTTPS width",width);
            check(m.noteWidth>=m.noteSize*19 && m.noteSize<m.authorSize,"credit suffix",width);
            check(m.authorWidth+m.noteWidth+(m.stackedCredits?0:m.urlWidth+SettingsLayout.CREDIT_SEPARATOR)
                    ==info,"aligned right edge",width);
            check(m.headerHeight==SettingsLayout.SYSTEM_BAND+2*m.creditHeight+SettingsLayout.STATUS_ROW+24,
                    "status and safe inset",width);
            int item = m.navigation - 2 * m.inset;
            check(m.iconInset + m.icon + 4 <= m.labelInset, "icon overlap", width);
            check(m.labelInset + 4.1 * m.labelSize <= item, "longest tab label", width);
            check(m.editorModesHeight-8>=56 && m.editorToolsHeight-8>=56, "editor tap height",width);
            int content = width - m.navigation - m.end;
            check(m.headerHeight+2*m.editorModesHeight+m.editorToolsHeight+52+
                    m.editorMapHeight+66+92+16<=1080,"window save row visible",width);
            check(m.editorMapHeight*2<=content && m.editorMapHeight>=Math.min(336,content/2),
                    "map fills available space",width);
            check(m.editorFollowWidth>=m.switchWidth+SettingsLayout.FOLLOW_MAIN.length()*m.actionSize+Math.round(30*Math.min(1f,width/1440f))+10,"follow label fits",width);
            check((content-m.editorFollowWidth-24)/2>=8*13+24,"position action fits",width);
            check((content-16)/4>=5*m.actionSize+8,"all four shortcuts fit",width);
            check(content/3-26>=5*16,"three modes fit",width);
            check((content-32)*1.15/3.3>=5*m.actionSize+16,"warning shortcuts fit",width);
            check(SettingsLayout.FREE_HINT.length()*m.bodySize+26<=content,"free hint fits",width);
            check(m.headerHeight+5*m.rowHeight+4*m.rowGap+28<=1080,"all tabs visible",width);
            check(content-48-m.updateButtonWidth-12>=10*m.bodySize,"update info fits",width);
            check(m.updateButtonHeight>=66 && m.updateButtonWidth>=6*m.actionSize+16,"update action",width);
            int pair=m.singleColumn ? content-48 : m.sourceWidth;
            check(pair>=2*(7*m.actionSize+16)+10,"download sources",width);
            check(m.singleColumn ? m.sourceWidth==-1 : content-48-pair>=10*m.bodySize,"source labels",width);
            check(content >= width * 0.69, "settings width", width);
            int tile = m.singleColumn ? content : (content - 18) / 2;
            check(tile >= m.switchWidth + 60 + 8 * m.titleSize, "switch room", width);
            check((content - 36) / 3 >= 8 * m.actionSize + 16, "permission room", width);
        }
        System.out.println("SettingsLayoutChecks OK (720..2400 px)");
    }
}
