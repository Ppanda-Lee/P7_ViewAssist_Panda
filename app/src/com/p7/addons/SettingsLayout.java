package com.p7.addons;

/** Physical pixels measured within the 1440 px P7 settings pane, excluding the vehicle controls. */
final class SettingsLayout {
    static final int SAFE_TOP = 180;
    // The launcher draws the avatar and status icons over both window bounds.
    // Keep the header independent of overlay positions and editor insets.
    static final int SYSTEM_BAND = 88, CREDIT_ROW = 34, STATUS_ROW = 44;
    static final int HEADER_RULE = SYSTEM_BAND + 2 * CREDIT_ROW + STATUS_ROW + 6;
    static final int HEADER_HEIGHT = HEADER_RULE + 18;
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
