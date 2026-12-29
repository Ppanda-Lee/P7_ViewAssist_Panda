import java.io.IOException;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.Enumeration;
import java.util.zip.CRC32;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;

/**
 * Repackage the patched base APK:
 *  - replace main dex from build copy and update the fixed base's app label,
 *  - remove old META-INF signatures and old classes2.dex,
 *  - write the newly compiled helper dex as classes2.dex,
 *  - preserve STORED vs DEFLATED for existing entries (resources.arsc must stay STORED).
 *
 * Usage:
 *   java ApkRepacker.java <base.apk> <classes2.dex> <out-unsigned.apk> <patched-main.dex>
 */
public final class ApkRepacker {
    public static void main(String[] args) throws Exception {
        if (args.length != 4) {
            System.err.println("usage: ApkRepacker <base.apk> <classes2.dex> <out.apk> <patched-main.dex>");
            System.exit(2);
        }
        File base = new File(args[0]);
        File art = new File(base.getAbsoluteFile().getParentFile().getParentFile(), "artwork");
        int icons = 0;
        File helper = new File(args[1]);
        File out = new File(args[2]);

        byte[] helperBytes = readAll(helper);
        int kept = 0;
        int skipped = 0;
        try (ZipFile in = new ZipFile(base);
             ZipOutputStream zos = new ZipOutputStream(new FileOutputStream(out))) {
            Enumeration<? extends ZipEntry> entries = in.entries();
            while (entries.hasMoreElements()) {
                ZipEntry entry = entries.nextElement();
                String name = entry.getName();
                if (name.startsWith("META-INF/") || "classes2.dex".equals(name)) {
                    skipped++;
                    continue;
                }
                byte[] data;
                if ("res/raw/adb_key.pem".equals(name)) {
                    name = "res/raw/privacy.txt";
                    data = "Connection credentials are generated on this installation.\n"
                            .getBytes(java.nio.charset.StandardCharsets.US_ASCII);
                } else if ("classes.dex".equals(name)) {
                    data = readAll(new File(args[3]));
                } else if ("res/drawable/ic_launcher.xml".equals(name)) {
                    data = readAll(new File(base.getParentFile(), "resources/" + name));
                } else if (name.endsWith("/ic_launcher.png")) {
                    int size;
                    switch (name) {
                        case "res/mipmap-mdpi-v4/ic_launcher.png": size=48; break;
                        case "res/mipmap-hdpi-v4/ic_launcher.png": size=72; break;
                        case "res/mipmap-xhdpi-v4/ic_launcher.png": size=96; break;
                        case "res/mipmap-xxhdpi-v4/ic_launcher.png": size=144; break;
                        case "res/mipmap-xxxhdpi-v4/ic_launcher.png": size=192; break;
                        default: throw new IOException("Unknown launcher icon " + name);
                    }
                    data=readAll(new File(art,"panda-"+size+".png"));
                    icons++;
                } else {
                    data = readEntry(in, entry);
                    if ("resources.arsc".equals(name)) {
                        redirectRemovedResource(data);
                        setPandaLabel(data);
                    }
                }
                verifyEntry(name, data);
                ZipEntry ne = new ZipEntry(name);
                ne.setTime(entry.getTime());
                if (entry.getMethod() == ZipEntry.STORED) {
                    ne.setMethod(ZipEntry.STORED);
                    ne.setSize(data.length);
                    ne.setCompressedSize(data.length);
                    ne.setCrc(crc32(data));
                } else {
                    ne.setMethod(ZipEntry.DEFLATED);
                }
                zos.putNextEntry(ne);
                zos.write(data);
                zos.closeEntry();
                kept++;
            }

            if (icons != 5) throw new IOException("Incomplete launcher icon set");
            for (String side : new String[]{"left.png","right.png"}) {
                byte[] png=readAll(new File(art,side));
                verifyEntry(side,png);
                zos.putNextEntry(new ZipEntry("assets/"+side));
                zos.write(png);
                zos.closeEntry();
                kept++;
            }
            verifyEntry("classes2.dex", helperBytes);
            ZipEntry helperEntry = new ZipEntry("classes2.dex");
            helperEntry.setMethod(ZipEntry.DEFLATED);
            helperEntry.setTime(System.currentTimeMillis());
            zos.putNextEntry(helperEntry);
            zos.write(helperBytes);
            zos.closeEntry();
            kept++;
        }
        System.out.println("repacked entries=" + kept + " skipped=" + skipped + " -> " + out.getAbsolutePath());
    }

    // The pinned APK has a single UTF-8 string/app_name. Both labels have
    // identical UTF-16 and UTF-8 lengths, so string-pool offsets stay valid.
    private static void setPandaLabel(byte[] table) throws IOException {
        String oldName = "P7\u5168\u89c6\u5f71\u50cf\u5206\u652f\u7248";
        String newName = "P7\u5168\u89c6\u5f71\u50cf\u718a\u732b\u7248";
        byte[] before = oldName.getBytes(java.nio.charset.StandardCharsets.UTF_8);
        byte[] after = newName.getBytes(java.nio.charset.StandardCharsets.UTF_8);
        if (oldName.length() != newName.length() || before.length != after.length)
            throw new IOException("App label length mismatch");
        int offset = -1;
        for (int i = 2; i + before.length < table.length; i++) {
            if (table[i-2] != oldName.length() || table[i-1] != before.length
                    || table[i+before.length] != 0
                    || !java.util.Arrays.equals(table, i, i+before.length, before, 0, before.length))
                continue;
            if (offset >= 0) throw new IOException("Ambiguous base app label");
            offset = i;
        }
        if (offset < 0) throw new IOException("Base app label not found");
        System.arraycopy(after, 0, table, offset, after.length);
    }

    // Fixed base APK. Keep the raw resource ID valid and all offsets unchanged.
    private static void redirectRemovedResource(byte[] table) throws IOException {
        int count = 0;
        for (java.nio.charset.Charset charset : new java.nio.charset.Charset[] {
                java.nio.charset.StandardCharsets.UTF_8, java.nio.charset.StandardCharsets.UTF_16LE }) {
            byte[] oldPath = "res/raw/adb_key.pem".getBytes(charset);
            byte[] newPath = "res/raw/privacy.txt".getBytes(charset);
            if (oldPath.length != newPath.length) throw new IOException("Resource path length");
            for (int i = 0; i <= table.length - oldPath.length; i++) {
                if (!java.util.Arrays.equals(table,i,i+oldPath.length,oldPath,0,oldPath.length)) continue;
                System.arraycopy(newPath,0,table,i,newPath.length);
                count++;
            }
        }
        if (count != 1) throw new IOException("Unexpected raw resource table");
    }

    private static void verifyEntry(String name, byte[] data) throws IOException {
        if (name.matches("(?i).*\\.(pem|key|p12|pfx|jks|keystore|pass|env|log|db|bundle)$")
                || new String(data, java.nio.charset.StandardCharsets.ISO_8859_1)
                    .matches("(?s).*-----BEGIN [A-Z0-9 ]*PRIVATE KEY-----.*"))
            throw new IOException("Private material in APK entry: " + name);
    }

    private static byte[] readEntry(ZipFile zip, ZipEntry entry) throws Exception {
        try (InputStream in = zip.getInputStream(entry);
             ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            return out.toByteArray();
        }
    }

    private static byte[] readAll(File file) throws Exception {
        try (InputStream in = new java.io.FileInputStream(file);
             ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            return out.toByteArray();
        }
    }

    private static long crc32(byte[] data) {
        CRC32 crc = new CRC32();
        crc.update(data);
        return crc.getValue();
    }
}
