package com.p7.addons;

public class UpdateChecks {
    private static void check(boolean ok, String msg) {
        if (!ok) throw new AssertionError(msg);
    }

    public static void main(String[] args) {
        check(ReleaseInfo.VERSION.startsWith("P"), "release version prefix");
        check(ReleaseInfo.VERSION_CODE == AppUpdater.versionCode(ReleaseInfo.VERSION),
                "generated versionCode follows versionName");
        check(AppUpdater.versionCode("P2.2.0") == 20200, "P2.2.0 code");
        check(AppUpdater.versionCode("P3.1.1") == 30101, "P3.1.1 code");
        check(AppUpdater.versionCode("P2.1.9") == 20109, "P2.1.9 code");
        check(AppUpdater.versionCode(null) == -1, "null code");
        check(AppUpdater.versionCode("Ce2.1.9") == -1, "legacy prefix");
        check(AppUpdater.versionCode("P2.1") == -1, "short version");
        check(AppUpdater.versionCode("P2.1.100") == -1, "three-digit patch");
        check(AppUpdater.versionCode("P2.2.0-test") == -1, "suffix");

        check(AppUpdater.apiUrl(true).equals(AppUpdater.MIRROR_PREFIX + AppUpdater.RELEASES_API),
                "mirror api url");
        check(AppUpdater.apiUrl(false).equals(AppUpdater.RELEASES_API), "direct api url");
        String apk = "https://github.com/Ppanda-Lee/P7_ViewAssist_Panda/releases/download/P2.2.0/P7_VA_P2.2.0.apk";
        String sixtyFourA = new String(new char[64]).replace('\0', 'a');
        check(AppUpdater.validAsset("P2.2.0","P7_VA_P2.2.0.apk",apk),"official asset");
        check(!AppUpdater.validAsset("P2.2.0","test.apk",apk),"unrelated APK");
        check(!AppUpdater.validAsset("P2.2.0","../P7_VA_P2.2.0.apk",apk),"noncanonical name");
        check(!AppUpdater.validAsset("P2.2.1","P7_VA_P2.2.1.apk",apk),"wrong release");
        check(AppUpdater.versionCode("P1844674407370956.0.0")==-1,"overflow");
        AppUpdater.Release r = new AppUpdater.Release("P2.2.0", "title", "notes", "page",
                "P7_VA_P2.2.0.apk", apk, sixtyFourA, 123, 20200, true);
        check(AppUpdater.downloadUrl(r, true).equals(AppUpdater.MIRROR_PREFIX + apk), "mirror download url");
        check(AppUpdater.downloadUrl(r, false).equals(apk), "direct download url");
        check(AppUpdater.cacheName(r).equals(sixtyFourA+"-P7_VA_P2.2.0.apk"),"cache identity");
        check(!AppUpdater.validAsset(r.tag,r.apkName,apk+"?other"),"exact URL");
        check(!AppUpdater.validAsset(r.tag,r.apkName,apk.replace("github.com","example.org")),"source");
        check(AppUpdater.isSha256(sixtyFourA), "sha shape");
        check(!AppUpdater.isSha256(sixtyFourA.substring(1)), "short sha");
        check("ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad"
                .equals(AppUpdater.sha256("abc".getBytes(java.nio.charset.StandardCharsets.US_ASCII))), "sha256");
        String notes = AppUpdater.readableNotes("## P2.2.0\n- **镜像**更新\n- 查看[说明](https://example.com)");
        check(notes.equals("P2.2.0\n• 镜像更新\n• 查看说明"), "readable release notes: " + notes);
        System.out.println("UpdateChecks OK");
    }
}
