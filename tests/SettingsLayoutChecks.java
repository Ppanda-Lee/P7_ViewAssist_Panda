package com.p7.addons;

public final class SettingsLayoutChecks {
    private static void check(boolean ok, String what, int width) {
        if (!ok) throw new AssertionError(what + " at " + width);
    }

    public static void main(String[] args) {
        // Screen coordinates include the car's 120 px launcher strip.
        SettingsLayout p7 = new SettingsLayout(1440);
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
            check(m.labelInset + 2.2 * m.labelSize < item, "label clipping", width);
            int content = width - m.navigation - m.end;
            check(content >= width * 0.69, "settings width", width);
            int tile = m.singleColumn ? content : (content - 18) / 2;
            check(tile >= m.switchWidth + 60 + 8 * m.titleSize, "switch room", width);
            check((content - 36) / 3 >= 8 * m.actionSize + 16, "permission room", width);
        }
        System.out.println("SettingsLayoutChecks OK (720..2400 px)");
    }
}
