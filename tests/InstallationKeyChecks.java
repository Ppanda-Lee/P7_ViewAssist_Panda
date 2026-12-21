package com.p7.addons;

import java.util.Arrays;
import java.security.GeneralSecurityException;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;

/** Host-side envelope checks. No device or production secrets are used. */
public final class InstallationKeyChecks {
    private static void reject(SecretKey key, byte[] data) throws Exception {
        try {
            InstallationKey.open(key,data);
            throw new AssertionError("invalid envelope accepted");
        } catch (GeneralSecurityException | java.io.IOException expected) {}
    }
    public static void main(String[] args) throws Exception {
        KeyGenerator gen = KeyGenerator.getInstance("AES");
        gen.init(256);
        SecretKey key = gen.generateKey();
        byte[] data = new byte[1220];
        new java.security.SecureRandom().nextBytes(data);
        byte[] sealed = InstallationKey.seal(key,data);
        if (!Arrays.equals(data, InstallationKey.open(key,sealed))) throw new AssertionError();
        if (Arrays.equals(sealed,InstallationKey.seal(key,data))) throw new AssertionError();
        reject(gen.generateKey(),sealed);
        reject(key,Arrays.copyOf(sealed,15));
        sealed[sealed.length-1] ^= 1;
        reject(key,sealed);
        System.out.println("PASS: envelope roundtrip, new IV, wrong key, truncation and tamper rejection");
    }
}
