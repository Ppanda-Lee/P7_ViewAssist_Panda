package com.p7.addons;

/** Physical pixels measured within the 1440 px P7 settings pane, excluding the vehicle controls. */
final class SettingsLayout {
    static final String FOLLOW_MAIN = "副窗同步主窗";
    static final int UPDATE_TAB = 4;
    // Ignore transient zero/tiny surfaces while the launcher reparents the task.
    static boolean needsReflow(int previous, int width, int height) {
        return width>=480 && height>0 && Math.abs(width-previous)>4;
    }
    static String addWindowEvent(String history,String event) {
        String rows=history.isEmpty()?event:history+"\n"+event;
        int count=1;
        for(int i=rows.length()-1;i>=0;i--) {
            if(rows.charAt(i)=='\n' && ++count>12) return rows.substring(i+1);
        }
        return rows;
    }
    static final String[] TITLES = {"画面","预警","系统","窗口布局","软件更新"};
    static final int[] ORDER = {0,3,1,2,UPDATE_TAB};
    static int validTab(int tab) { return tab>=0 && tab<TITLES.length ? tab : 0; }
    static boolean updateBadge(int current, int checked) { return current>0 && checked>current; }
    static final int SAFE_TOP = 180;
    // The launcher draws the avatar and status icons over both window bounds.
    // Keep the header independent of overlay positions and editor insets.
    static final int SYSTEM_BAND = 88, CREDIT_ROW = 34, STATUS_ROW = 44;
    static final int HEADER_RULE = SYSTEM_BAND + 2 * CREDIT_ROW + STATUS_ROW + 6;
    static final int HEADER_HEIGHT = HEADER_RULE + 18;
    // The preview dialog uses dp for its heading but the launcher reserves
    // physical pixels. Keep both the title and the first action row clear.
    static int previewTop(int heading,int divider,int gap) {
        return Math.max(SYSTEM_BAND,SAFE_TOP-heading-divider-gap);
    }
    static final String ORIGINAL_URL = "https://github.com/Hades-Heyds/P7_ViewAssist";
    static final String REPOSITORY = "Ppanda-Lee/P7_ViewAssist_Panda";
    static final String PANDA_URL = "https://github.com/"+REPOSITORY;
    static final String DOWNLOAD_URL = PANDA_URL+"/releases";
    static final String SUPPORT = "技术支持：月光下一缕发丝&8295P车友们";
    static final String ORIGINAL = "原作者  Hades-Heyds";
    static final String PANDA = "改版作者  熊猫";
    static final String FREE = "完全免费  ·  禁止倒卖";
    final boolean stackedCredits;
    final int creditHeight, headerHeight, authorSize, urlSize, noteSize, noteWidth, urlWidth;
    static final int CREDIT_SEPARATOR = 20;
    final int brandWidth, logo, logoGap, authorWidth;
    final int navigation, inset, end, rowHeight, rowGap, icon, iconInset, labelInset, labelSize;
    final int switchWidth;
    final int sectionSize, titleSize, bodySize, detailSize, actionSize, actionHeight;
    final boolean singleColumn;
    final int editorModesHeight, editorToolsHeight, editorMapHeight, editorFollowWidth;
    final int updateButtonWidth, updateButtonHeight, sourceWidth;
    static final String PARK_TITLE = "P 挡自动弹窗";
    static final String[] VIEW_MODES={ViewGesture.label(0),ViewGesture.label(1),"自由布局"};
    static final String FREE_HINT="双击画面编辑取景，拖动边缘改变形状";
    static final String[] MANUAL_STEPS={"点上方按钮选择窗口，拖动到想要的位置。","双击画面进入编辑，单指移动画面，双指缩放，拖边调整大小。","再次双击保存，点右下角「完成」退出。"};
    static final String PARK_DESCRIPTION = "收到开门预警时，显示对应侧影像\n确认副驾有人时，显示双侧影像 15 秒";

    // Keep asymmetric preferences intact until the driver operates the merged switch.
    static boolean parkChecked(boolean door, boolean passenger) {
        return door || passenger;
    }

    static String parkNote(boolean door, boolean passenger) {
        if (door != passenger) {
            return (door ? "沿用旧设置，仅开门预警时弹窗。" : "沿用旧设置，仅副驾有人时弹窗。")
                    + "关闭后重新开启，两项同时生效。";
        }
        return "副驾弹窗可提前关闭。离开 P 挡或确认副驾无人后，才会再次触发。";
    }

    static String linkStatus(boolean active, boolean requested, String status) {
        if (!active) return requested ? "启动中…" : "未运行";
        return "已启动".equals(status) ? "等待信号" : status;
    }

    SettingsLayout(int width) {
        // On smaller split screens reserve more of the window for the two settings columns.
        float scale = Math.min(1f, width / 1440f);
        float compact = Math.min(1f, Math.max(0f, (width - 900) / 540f));
        navigation = Math.round((320 + 91 * compact) * scale);
        brandWidth = Math.max(208,navigation);
        logo = Math.max(46,Math.round(76 * scale));
        logoGap = Math.max(9,Math.round(18 * scale));
        inset = Math.round((22 + 24 * compact) * scale);
        end = Math.round((22 + 10 * compact) * scale);
        int infoWidth=width-brandWidth-end;
        // The two full HTTPS addresses are read-only. In narrow panes reserve a line
        // per URL rather than abbreviating it or shrinking the surrounding credits.
        stackedCredits=infoWidth<940;
        creditHeight=stackedCredits?52:CREDIT_ROW;
        headerHeight=HEADER_HEIGHT+2*(creditHeight-CREDIT_ROW);
        authorSize=stackedCredits?18:20;
        authorWidth=stackedCredits?182:196;
        noteSize=stackedCredits?14:15;
        noteWidth=stackedCredits?infoWidth-authorWidth:304;
        urlWidth=stackedCredits?infoWidth:infoWidth-authorWidth-CREDIT_SEPARATOR-noteWidth;
        urlSize=Math.min(stackedCredits?17:19,(urlWidth-5)/24);
        rowHeight = Math.max(64, Math.round(107 * scale));
        rowGap = Math.max(8, Math.round(16 * scale));
        icon = Math.max(24, Math.round(38 * scale));
        iconInset = Math.round(36 * scale);
        labelInset = Math.round(100 * scale);
        labelSize = Math.max(20, Math.round(31 * scale));
        switchWidth = Math.round(64 + 36 * compact);
        sectionSize = Math.round(19 + 5 * compact);
        titleSize = Math.round(20 + 7 * compact);
        bodySize = Math.round(16 + 4 * compact);
        detailSize = Math.round(15 + 4 * compact);
        actionSize = Math.round(16 + 5 * compact);
        actionHeight = Math.round(48 + 12 * compact);
        singleColumn = width - navigation - end < 700;
        updateButtonWidth = Math.max(144, Math.round(211 * scale));
        updateButtonHeight = Math.max(66, Math.round(76 * scale));
        sourceWidth = singleColumn ? -1 : Math.max(314,Math.round(435 * scale));
        // Leave 56 physical pixels after the top and bottom margins in narrow panes.
        editorModesHeight = Math.max(64, Math.round(84 * scale));
        editorToolsHeight = Math.max(64, Math.round(72 * scale));
        // Reserve room for the mode hint and the complete save row on the P7.
        int followMin = switchWidth + FOLLOW_MAIN.length()*actionSize + Math.round(30*scale) + 12;
        editorFollowWidth = Math.max(followMin, Math.round((width-navigation-end)*.30f));
        // 18 px after shortcuts, 14 after scenes, 20 above map. Keep 16 below save.
        int available=1080-headerHeight-2*editorModesHeight-editorToolsHeight-52-66-92-16;
        editorMapHeight = Math.min(available,Math.min(408,(width-navigation-end)/2));
    }

    static String permissionLabel(String name, boolean granted) {
        return granted ? "✓  " + name + "已授权" : name + "：点此授权";
    }

    // Keep the two permission indicators distinct from the window position action.
    static int permissionFill(boolean night, boolean granted) {
        if (granted) return night ? 0xFF0B5745 : 0xFF117653;
        return night ? 0xFF202125 : 0xFFE8EBEE;
    }

    static int permissionText(boolean night, boolean granted) {
        if (granted) return night ? 0xFFA3F6D4 : 0xFFFFFFFF;
        return night ? 0xFFFFAC98 : 0xFFA23526;
    }
}
