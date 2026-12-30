package com.p7.addons;

import android.content.Context;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyProperties;
import android.util.AtomicFile;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.security.KeyPairGenerator;
import java.security.KeyStore;
import java.util.Arrays;
import java.util.Base64;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

/** The legacy client expects base64 PKCS#8. Only authenticated ciphertext
 * goes to disk. The wrapping key stays in the application's Android Keystore. */
public final class InstallationKey {
    private static final String ALIAS = "p7va.install.wrap.v1";
    private static final String STORE = "AndroidKeyStore";
    private InstallationKey() {}

    static synchronized void reset(Context context) {
        AtomicFile file = new AtomicFile(new File(context.getNoBackupFilesDir(), "connection.v1"));
        file.delete();
        try {
            KeyStore store = KeyStore.getInstance(STORE);
            store.load(null);
            store.deleteEntry(ALIAS);
        } catch (Exception unavailable) {
            // The installation identity was removed; an unused wrapping key cannot restore it.
            android.util.Log.w("P7Addons", "Could not remove unused installation wrapping key");
        }
    }

    // Called on the settings worker before the service starts. Never fall
    // back to an embedded identity or silently replace unreadable key data.
    static synchronized byte[] load(Context context) throws Exception {
        AtomicFile file = new AtomicFile(new File(context.getNoBackupFilesDir(), "connection.v1"));
        KeyStore store = KeyStore.getInstance(STORE);
        store.load(null);
        SecretKey wrapping = (SecretKey) store.getKey(ALIAS, null);
        boolean existing = file.getBaseFile().exists();
        if (wrapping == null) {
            if (existing) throw new IOException("设备密钥不可用");
            KeyGenerator generator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, STORE);
            generator.init(new KeyGenParameterSpec.Builder(ALIAS,
                    KeyProperties.PURPOSE_ENCRYPT | KeyProperties.PURPOSE_DECRYPT)
                    .setKeySize(256).setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                    .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE).build());
            wrapping = generator.generateKey();
        }
        byte[] der = null;
        try {
            if (existing) {
                der = open(wrapping, file.readFully());
            } else {
                KeyPairGenerator generator = KeyPairGenerator.getInstance("RSA");
                generator.initialize(2048);
                der = generator.generateKeyPair().getPrivate().getEncoded();
                byte[] sealed = seal(wrapping, der);
                FileOutputStream out = file.startWrite();
                try {
                    out.write(sealed);
                    file.finishWrite(out);
                } catch (Exception ex) {
                    file.failWrite(out);
                    throw ex;
                }
                if (!Arrays.equals(sealed, file.readFully())) throw new IOException("密钥保存失败");
            }
            return Base64.getEncoder().encode(der);
        } finally {
            if (der != null) Arrays.fill(der, (byte)0);
        }
    }

    static byte[] seal(SecretKey key, byte[] data) throws Exception {
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(Cipher.ENCRYPT_MODE, key);
        byte[] iv = cipher.getIV();
        if (iv.length != 12) throw new IOException("Unexpected IV size");
        byte[] result = Arrays.copyOf(iv, iv.length + cipher.getOutputSize(data.length));
        cipher.doFinal(data, 0, data.length, result, iv.length);
        return result;
    }

    static byte[] open(SecretKey key, byte[] sealed) throws Exception {
        if (sealed.length <= 28) throw new IOException("Incomplete data");
        Cipher cipher = Cipher.getInstance("AES/GCM/NoPadding");
        cipher.init(Cipher.DECRYPT_MODE, key, new GCMParameterSpec(128, sealed, 0, 12));
        return cipher.doFinal(sealed, 12, sealed.length - 12);
    }

    // The service already handles an empty result by aborting connection.
    public static byte[] forService(Context context) {
        try { return load(context); }
        catch (Exception ex) { return new byte[0]; }
    }
}
