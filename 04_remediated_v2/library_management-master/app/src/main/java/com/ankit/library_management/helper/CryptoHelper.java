package com.ankit.library_management.helper;

import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyProperties;
import android.util.Base64;

import java.nio.charset.StandardCharsets;
import java.security.KeyStore;

import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

/**
 * Field-level encryption for data stored on the device (NIC 5.2 "Storing Secrets").
 * AES-256-GCM with a key held in the Android Keystore (the key never leaves the keystore).
 * The column/field name is bound in as associated data, so a ciphertext copied into a
 * different column fails authentication. Any failure returns null (fail closed): the
 * caller must treat null as "no valid data", never fall back to plaintext.
 */
public final class CryptoHelper {
    private static final String ANDROID_KEYSTORE = "AndroidKeyStore";
    private static final String KEY_ALIAS = "library_app_key_v1";
    private static final String TRANSFORMATION = "AES/GCM/NoPadding";
    private static final String PREFIX = "enc1:";
    private static final int TAG_BITS = 128;
    private static final int IV_BYTES = 12;

    private CryptoHelper() {}

    private static synchronized SecretKey getKey() throws Exception {
        KeyStore ks = KeyStore.getInstance(ANDROID_KEYSTORE);
        ks.load(null);
        if (!ks.containsAlias(KEY_ALIAS)) {
            KeyGenerator kg = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, ANDROID_KEYSTORE);
            kg.init(new KeyGenParameterSpec.Builder(KEY_ALIAS,
                    KeyProperties.PURPOSE_ENCRYPT | KeyProperties.PURPOSE_DECRYPT)
                    .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                    .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                    .setKeySize(256)
                    .build());
            return kg.generateKey();
        }
        return (SecretKey) ks.getKey(KEY_ALIAS, null);
    }

    /** Returns "enc1:" + Base64(iv || ciphertext+tag), or null on any failure. */
    public static String encrypt(String plain, String aad) {
        if (plain == null) return null;
        try {
            Cipher c = Cipher.getInstance(TRANSFORMATION);
            c.init(Cipher.ENCRYPT_MODE, getKey());
            c.updateAAD(aad.getBytes(StandardCharsets.UTF_8));
            byte[] iv = c.getIV();
            byte[] ct = c.doFinal(plain.getBytes(StandardCharsets.UTF_8));
            byte[] out = new byte[iv.length + ct.length];
            System.arraycopy(iv, 0, out, 0, iv.length);
            System.arraycopy(ct, 0, out, iv.length, ct.length);
            return PREFIX + Base64.encodeToString(out, Base64.NO_WRAP);
        } catch (Exception e) {
            return null;
        }
    }

    /** Returns the plaintext, or null if the value is missing, tampered with, or from another field. */
    public static String decrypt(String stored, String aad) {
        if (stored == null || !stored.startsWith(PREFIX)) return null;
        try {
            byte[] in = Base64.decode(stored.substring(PREFIX.length()), Base64.NO_WRAP);
            if (in.length <= IV_BYTES) return null;
            Cipher c = Cipher.getInstance(TRANSFORMATION);
            c.init(Cipher.DECRYPT_MODE, getKey(), new GCMParameterSpec(TAG_BITS, in, 0, IV_BYTES));
            c.updateAAD(aad.getBytes(StandardCharsets.UTF_8));
            byte[] pt = c.doFinal(in, IV_BYTES, in.length - IV_BYTES);
            return new String(pt, StandardCharsets.UTF_8);
        } catch (Exception e) {
            return null;
        }
    }
}
