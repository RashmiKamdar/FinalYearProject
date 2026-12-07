package com.ankit.library_management.helper;

import android.os.Build;

import java.io.File;

/**
 * Basic rooted-device indicators (NIC 5.1/5.2). Best-effort only: a determined attacker can
 * hide root, so this raises the bar but is not a guarantee.
 */
public final class RootCheck {
    private static final String[] SU_PATHS = {
            "/system/app/Superuser.apk", "/sbin/su", "/system/bin/su", "/system/xbin/su",
            "/data/local/xbin/su", "/data/local/bin/su", "/system/sd/xbin/su",
            "/system/bin/failsafe/su", "/data/local/su", "/su/bin/su"
    };

    private RootCheck() {}

    public static boolean isRooted() {
        String tags = Build.TAGS;
        if (tags != null && tags.contains("test-keys")) return true;
        for (String p : SU_PATHS) {
            if (new File(p).exists()) return true;
        }
        return false;
    }
}
