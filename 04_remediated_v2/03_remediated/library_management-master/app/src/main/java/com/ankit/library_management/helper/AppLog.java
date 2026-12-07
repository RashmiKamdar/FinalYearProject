package com.ankit.library_management.helper;

/** Replacement for android.util.Log. Responses and personal data are never written to logcat. */
public final class AppLog {
    private AppLog() {}
    public static void d(String tag, String msg) {}
    public static void i(String tag, String msg) {}
    public static void v(String tag, String msg) {}
    public static void w(String tag, String msg) {}
    public static void e(String tag, String msg) {}
    public static void e(String tag, String msg, Throwable t) {}
}
