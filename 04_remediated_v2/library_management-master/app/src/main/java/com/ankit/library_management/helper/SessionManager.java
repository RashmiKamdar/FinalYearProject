package com.ankit.library_management.helper;

import android.content.Context;
import android.content.SharedPreferences;

import com.ankit.library_management.MyApplication;

/**
 * Token-based session (NIC 4.2). The server issues a token with a lifetime at login.
 * The token and its expiry are stored encrypted (CryptoHelper), so editing the file by hand
 * invalidates the session. A session is valid only while a decryptable, unexpired token exists.
 */
public class SessionManager {
    private static final String PREF_NAME = "Shopping";
    private static final String KEY_TOKEN = "token";
    private static final String KEY_EXPIRY = "expiry";
    private static final String LEGACY_KEY = "isLoggedIn";

    private final SharedPreferences pref;

    public SessionManager(Context context) {
        pref = context.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE);
        if (pref.contains(LEGACY_KEY)) {
            pref.edit().remove(LEGACY_KEY).commit();
        }
    }

    /** Start a session after the server issued a token that is valid for expiresInSeconds. */
    public void startSession(String token, long expiresInSeconds) {
        long expiryMillis = System.currentTimeMillis() + expiresInSeconds * 1000L;
        String encToken = CryptoHelper.encrypt(token, KEY_TOKEN);
        String encExpiry = CryptoHelper.encrypt(String.valueOf(expiryMillis), KEY_EXPIRY);
        if (encToken == null || encExpiry == null) {
            clear();
            return;
        }
        pref.edit().putString(KEY_TOKEN, encToken).putString(KEY_EXPIRY, encExpiry).commit();
    }

    /** Compatibility: setLogin(false) ends the session; setLogin(true) does nothing (a session needs a server token). */
    public void setLogin(boolean isLoggedIn) {
        if (!isLoggedIn) {
            clear();
        }
    }

    public void clear() {
        pref.edit().clear().commit();
    }

    public boolean isLoggedIn() {
        return readToken(pref) != null;
    }

    /** Current valid token for the API header, or null if there is no valid session. */
    public static String currentToken() {
        MyApplication app = MyApplication.getInstance();
        if (app == null) return null;
        return readToken(app.getSharedPreferences(PREF_NAME, Context.MODE_PRIVATE));
    }

    private static String readToken(SharedPreferences p) {
        String token = CryptoHelper.decrypt(p.getString(KEY_TOKEN, null), KEY_TOKEN);
        String expiry = CryptoHelper.decrypt(p.getString(KEY_EXPIRY, null), KEY_EXPIRY);
        if (token == null || expiry == null) return null;
        try {
            if (System.currentTimeMillis() >= Long.parseLong(expiry)) return null;
        } catch (NumberFormatException e) {
            return null;
        }
        return token;
    }
}
