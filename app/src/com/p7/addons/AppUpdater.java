package com.p7.addons;

import android.content.Context;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.pm.Signature;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

import javax.net.ssl.HttpsURLConnection;

/**
 * P2.2.0 in-app update client.
 *
 * This class follows the same public-release flow as XPHelper:
 *   GitHub Releases API -> APK asset -> DownloadManager/HTTP -> SHA-256 check
 *   -> signature check -> Android package installer confirmation.
 *
 * The optional mirror is gh-proxy.org. It is only a download transport: the
 * actual APK is always checked against the release SHA-256 and the p7va cert.
 */
final class AppUpdater {
    static final String PACKAGE = "com.xiaopeng.qa.camera";
    static final String REPO = "Ppanda-Lee/P7_ViewAssist_Panda";
    static final String RELEASES_API =
            "https://api.github.com/repos/" + REPO + "/releases?per_page=100";
    static final String MIRROR_PREFIX = "https://gh-proxy.org/";
    static final String KEY_MIRROR = "update_use_mirror";
    static final String UPLOAD_DIR = "updates";

    // SHA-256 of the p7va signing certificate (not the APK file digest).
    static final String SIGNER_SHA256 =
            "1880e272f7c0dc9351b84dc9c95fbc9144970a2736a187b0f79f8e16fda5be10";

    private static final int MAX_META = 4 * 1024 * 1024;
    private static final long MAX_APK = 32L * 1024 * 1024;
    private static final Pattern VERSION = Pattern.compile("^P(\\d+)\\.(\\d+)\\.(\\d+)$");

    private AppUpdater() {
    }

    static final class Release {
        final String tag;
        final String title;
        final String notes;
        final String pageUrl;
        final String apkName;
        final String apkUrl;
        final String sha256;
        final long apkSize;
        final int versionCode;
        final boolean prerelease;

        Release(String tag, String title, String notes, String pageUrl, String apkName,
                String apkUrl, String sha256, long apkSize, int versionCode, boolean prerelease) {
            this.tag = tag;
            this.title = title;
            this.notes = notes;
            this.pageUrl = pageUrl;
            this.apkName = apkName;
            this.apkUrl = apkUrl;
            this.sha256 = sha256;
            this.apkSize = apkSize;
            this.versionCode = versionCode;
            this.prerelease = prerelease;
        }
    }

    static final class Download {
        final File file;
        final boolean usedMirror;

        final boolean cached;
        Download(File file, boolean usedMirror) {
            this(file, usedMirror, false);
        }
        Download(File file, boolean usedMirror, boolean cached) {
            this.cached = cached;
            this.file = file;
            this.usedMirror = usedMirror;
        }
    }

    interface Progress {
        void onBytes(long done, long total);
    }

    /**
     * P3.1.1 -> 30101. The minor and patch fields are two decimal digits each.
     */
    static int versionCode(String version) {
        if (version == null) return -1;
        Matcher m = VERSION.matcher(version.trim());
        if (!m.matches()) return -1;
        try {
            long major = Long.parseLong(m.group(1));
            long minor = Long.parseLong(m.group(2));
            long patch = Long.parseLong(m.group(3));
            if (major > Integer.MAX_VALUE/10000 || minor > 99 || patch > 99) return -1;
            long code = major * 10000 + minor * 100 + patch;
            if (code <= 0 || code > Integer.MAX_VALUE) return -1;
            return (int) code;
        } catch (NumberFormatException bad) {
            return -1;
        }
    }

    static String apiUrl(boolean mirror) {
        return mirror ? MIRROR_PREFIX + RELEASES_API : RELEASES_API;
    }

    static String downloadUrl(Release release, boolean mirror) {
        return mirror ? MIRROR_PREFIX + release.apkUrl : release.apkUrl;
    }

    static Release latest(boolean preferMirror) throws IOException, JSONException {
        IOException first = null;
        if (preferMirror) {
            try {
                return fetch(apiUrl(true));
            } catch (IOException | JSONException failure) {
                first = asIo(failure);
            }
        }
        try {
            return fetch(apiUrl(false));
        } catch (IOException | JSONException failure) {
            if (first != null) {
                throw new IOException("镜像和 GitHub 直连均失败；镜像：" + first.getMessage()
                        + "；直连：" + failure.getMessage(), failure);
            }
            throw asIo(failure);
        }
    }

    private static IOException asIo(Exception failure) {
        return failure instanceof IOException
                ? (IOException) failure : new IOException(failure.getMessage(), failure);
    }

    private static Release fetch(String endpoint) throws IOException, JSONException {
        HttpsURLConnection c = (HttpsURLConnection) new URL(endpoint).openConnection();
        c.setConnectTimeout(10000);
        c.setReadTimeout(12000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("User-Agent", "P7VA-Updater/" + ReleaseInfo.VERSION);
        c.setRequestProperty("Accept", "application/vnd.github+json");
        InputStream in = null;
        try {
            int code = c.getResponseCode();
            if (code != 200) throw new IOException("HTTP " + code);
            in = c.getInputStream();
            byte[] raw = readLimited(in, MAX_META);
            Release release = newest(new JSONArray(new String(raw, StandardCharsets.UTF_8)));
            if (release == null) throw new IOException("未找到可更新的 P 版本发布");
            return release;
        } finally {
            if (in != null) try { in.close(); } catch (IOException ignored) {}
            c.disconnect();
        }
    }

    /**
     * Pick the highest P-version release that carries a P7_VA_*.apk asset.
     * Older CeX.Y.Z releases are intentionally ignored.
     */
    static Release newest(JSONArray releases) throws JSONException {
        Release best = null;
        for (int i = 0; i < releases.length(); i++) {
            JSONObject r = releases.optJSONObject(i);
            if (r == null || r.optBoolean("draft", false)) continue;
            String tag = r.optString("tag_name", "").trim();
            int vc = versionCode(tag);
            if (vc <= 0 || (best != null && vc <= best.versionCode)) continue;
            String apkName = "P7_VA_" + tag + ".apk";
            JSONArray assets = r.optJSONArray("assets");
            JSONObject chosen = null;
            if (assets != null) {
                for (int a = 0; a < assets.length(); a++) {
                    JSONObject candidate = assets.optJSONObject(a);
                    if (candidate == null) continue;
                    String name = candidate.optString("name", "");
                    if (apkName.equals(name)) {
                        chosen = candidate;
                        break;
                    }
                }
            }
            if (chosen == null) continue;
            String url = chosen.optString("browser_download_url", "");
            if (!validAsset(tag,apkName,url)) continue;
            String digest = chosen.optString("digest", "");
            if (digest.startsWith("sha256:")) digest = digest.substring("sha256:".length());
            digest = digest.trim().toLowerCase(Locale.ROOT);
            if (!isSha256(digest)) continue;
            long size = chosen.optLong("size", 0);
            if (size <= 0 || size > MAX_APK) continue;
            best = new Release(tag, r.optString("name", tag), r.optString("body", ""),
                    r.optString("html_url", ""), chosen.optString("name", apkName),
                    url, digest, size, vc, r.optBoolean("prerelease", false));
        }
        return best;
    }

    // Only the tagged application APK may be offered, never another test asset.
    static boolean validAsset(String tag,String name,String url) {
        return versionCode(tag)>0 && tag.equals(tag.trim()) && ("P7_VA_"+tag+".apk").equals(name)
                && ("https://github.com/"+REPO+"/releases/download/"+tag+"/"+name).equals(url);
    }

    // Only our own completed downloads at or below the running build are obsolete.
    static synchronized void clearInstalledUpdates(File dir, int installedCode) {
        File[] files = dir.listFiles();
        if (files == null) return;
        Pattern cache = Pattern.compile("[a-f0-9]{64}-P7_VA_(P[0-9]+\\.[0-9]+\\.[0-9]+)\\.apk");
        for (File file : files) {
            Matcher name = cache.matcher(file.getName());
            if (!name.matches() || !file.isFile()) continue;
            int code = versionCode(name.group(1));
            if (code > 0 && code <= installedCode) deleteQuietly(file);
        }
    }

    static String cacheName(Release release) { return release.sha256+"-"+release.apkName; }

    static synchronized Download download(Release r, boolean preferMirror, File dir, Progress progress)
            throws IOException {
        if (!validAsset(r.tag,r.apkName,r.apkUrl) || !isSha256(r.sha256)
                || r.apkSize<=0 || r.apkSize>MAX_APK) throw new IOException("更新包信息不匹配");
        if (dir == null || (!dir.isDirectory() && !dir.mkdirs()))
            throw new IOException("无法创建更新缓存目录");
        // Never stream into a path that the installer may already be reading.
        File dest = new File(dir, cacheName(r));
        if (stagedMatches(dest,r,r.sha256)) return new Download(dest,preferMirror,true);
        File part = File.createTempFile("p7-", ".part", dir);
        try {
            boolean mirror = fetchApk(r,preferMirror,part,progress);
            if (!part.renameTo(dest)) throw new IOException("无法保存已校验的安装包");
            return new Download(dest,mirror);
        } finally {
            deleteQuietly(part);
        }
    }

    private static boolean fetchApk(Release r,boolean preferMirror,File dest,Progress progress)
            throws IOException {
        String mirrorError = null;
        if (preferMirror) {
            try {
                downloadOne(downloadUrl(r, true), dest, r.apkSize, progress);
                verifyFile(dest, r, r.sha256);
                return true;
            } catch (Exception failure) {
                mirrorError = failure.getMessage();
                deleteQuietly(dest);
            }
        }
        try {
            downloadOne(downloadUrl(r, false), dest, r.apkSize, progress);
            verifyFile(dest, r, r.sha256);
            return false;
        } catch (Exception direct) {
            deleteQuietly(dest);
            if (mirrorError != null) {
                throw new IOException("镜像下载失败（" + mirrorError + "），直连也失败（"
                        + direct.getMessage() + "）", direct);
            }
            throw asIo(direct);
        }
    }

    private static boolean stagedMatches(File f, Release r, String sha) {
        return f.isFile() && f.length() == r.apkSize && sha.equalsIgnoreCase(sha256(f));
    }

    private static void verifyFile(File f, Release r, String sha) throws IOException {
        if (!f.isFile()) throw new IOException("下载文件不存在");
        if (f.length() != r.apkSize) throw new IOException("文件大小不符");
        String actual = sha256(f);
        if (!sha.equalsIgnoreCase(actual)) throw new IOException("SHA-256 校验失败");
    }

    private static void downloadOne(String endpoint, File dest, long expectedSize, Progress progress)
            throws IOException {
        HttpsURLConnection c = (HttpsURLConnection) new URL(endpoint).openConnection();
        c.setConnectTimeout(12000);
        c.setReadTimeout(30000);
        c.setInstanceFollowRedirects(true);
        c.setRequestProperty("User-Agent", "P7VA-Updater/" + ReleaseInfo.VERSION);
        c.setRequestProperty("Accept", "application/octet-stream");
        InputStream in = null;
        FileOutputStream out = null;
        try {
            int code = c.getResponseCode();
            if (code != 200) throw new IOException("HTTP " + code);
            long total = c.getContentLengthLong();
            if (total > 0 && total != expectedSize) throw new IOException("文件大小不符");
            in = c.getInputStream();
            out = new FileOutputStream(dest);
            byte[] buf = new byte[16384];
            long done = 0;
            int n;
            while ((n = in.read(buf)) > 0) {
                done += n;
                if (done > expectedSize) throw new IOException("文件大小不符");
                out.write(buf, 0, n);
                if (progress != null) progress.onBytes(done, total > 0 ? total : expectedSize);
            }
            out.flush();
            if (done <= 0 || (total > 0 && done != total))
                throw new IOException("下载不完整");
        } finally {
            if (in != null) try { in.close(); } catch (IOException ignored) {}
            if (out != null) try { out.close(); } catch (IOException ignored) {}
            c.disconnect();
        }
    }

    static void verifyInstalledPackage(Context context, File apk, Release r) throws Exception {
        verifyFile(apk,r,r.sha256);
        if (r.versionCode<=ReleaseInfo.VERSION_CODE) throw new IOException("更新版本必须高于当前版本");
        PackageManager pm = context.getPackageManager();
        PackageInfo info = pm.getPackageArchiveInfo(apk.getAbsolutePath(),
                PackageManager.GET_SIGNING_CERTIFICATES);
        if (info == null) throw new IOException("无法解析更新 APK");
        if (!PACKAGE.equals(info.packageName)) throw new IOException("包名不符");
        if (info.getLongVersionCode() != r.versionCode) throw new IOException("versionCode 不符");
        if (info.signingInfo == null) throw new IOException("APK 没有签名信息");
        Signature[] signers = info.signingInfo.getApkContentsSigners();
        if (signers == null || signers.length != 1) throw new IOException("签名者数量异常");
        String actual = sha256(signers[0].toByteArray());
        if (!SIGNER_SHA256.equals(actual)) throw new IOException("p7va 签名证书不符");
    }

    static String sha256(File file) {
        InputStream in = null;
        try {
            MessageDigest md = MessageDigest.getInstance("SHA-256");
            in = new FileInputStream(file);
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) md.update(buf, 0, n);
            return hex(md.digest());
        } catch (Exception e) {
            return "";
        } finally {
            if (in != null) try { in.close(); } catch (IOException ignored) {}
        }
    }

    static String sha256(byte[] data) {
        try {
            return hex(MessageDigest.getInstance("SHA-256").digest(data));
        } catch (Exception e) {
            return "";
        }
    }

    private static String hex(byte[] bytes) {
        StringBuilder s = new StringBuilder(bytes.length * 2);
        for (byte b : bytes) s.append(String.format(Locale.ROOT, "%02x", b & 255));
        return s.toString();
    }

    static boolean isSha256(String value) {
        return value != null && value.matches("[0-9a-fA-F]{64}");
    }

    /** Turn the small Markdown release note into readable dialog text. */
    static String readableNotes(String body) {
        if (body == null) return "";
        String s = body.replace("\r\n", "\n").replace("\r", "\n");
        s = s.replaceAll("(?m)^#{1,6}\\s*", "");
        s = s.replace("**", "").replace("__", "").replace("`", "");
        s = s.replaceAll("\\[([^]]+)]\\([^)]+\\)", "$1");
        s = s.replaceAll("(?m)^\\s*[-*]\\s+", "• ");
        return s.trim();
    }

    private static byte[] readLimited(InputStream in, int limit) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        int total = 0;
        while ((n = in.read(buf)) > 0) {
            total += n;
            if (total > limit) throw new IOException("响应过大");
            out.write(buf, 0, n);
        }
        return out.toByteArray();
    }

    static void deleteQuietly(File f) {
        if (f != null) try { f.delete(); } catch (RuntimeException ignored) {}
    }
}
