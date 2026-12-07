# Add project specific ProGuard rules here.
# You can control the set of applied configuration files using the
# proguardFiles setting in build.gradle.
#
# For more details, see
#   http://developer.android.com/guide/developing/tools/proguard.html

# If your project uses WebView with JS, uncomment the following
# and specify the fully qualified class name to the JavaScript interface
# class:
#-keepclassmembers class fqcn.of.javascript.interface.for.webview {
#   public *;
#}

# Uncomment this to preserve the line number information for
# debugging stack traces.
#-keepattributes SourceFile,LineNumberTable

# If you keep the line number information, uncomment this to
# hide the original source file name.
#-renamesourcefileattribute SourceFile

# ---- Part 4: R8 rules (libraries that use reflection or legacy classes) ----
-keepattributes Signature,*Annotation*,SourceFile,LineNumberTable
-dontwarn org.apache.http.**
-dontwarn android.net.http.**
-dontwarn com.android.volley.toolbox.**
-keep class com.android.volley.** { *; }
-keep public class * implements com.bumptech.glide.module.GlideModule
-keep public class * extends com.bumptech.glide.module.AppGlideModule
-keep class info.androidhive.barcode.** { *; }
-keep class me.dm7.barcodescanner.** { *; }
-keep class com.google.android.gms.vision.** { *; }
-dontwarn com.google.android.gms.**
