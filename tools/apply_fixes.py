"""
apply_fixes.py - applies the VAPT remediation fixes to a COPY of the original project.
Usage:  py -3.13 apply_fixes.py C:\\VAPT\\03_remediated\\library_management-master
Never run this on 01_original.
"""
import os, re, sys

if len(sys.argv) != 2:
    sys.exit("Usage: py -3.13 apply_fixes.py <project_root>")
root = sys.argv[1]
if "01_original" in root:
    sys.exit("REFUSED: do not patch 01_original.")

app = os.path.join(root, "app")
main = os.path.join(app, "src", "main")
java_root = os.path.join(main, "java")
results = []

def rd(p):
    with open(p, encoding="utf-8") as f:
        return f.read()

def wr(p, s):
    os.makedirs(os.path.dirname(p), exist_ok=True)
    with open(p, "w", encoding="utf-8", newline="") as f:
        f.write(s)

def patch(label, path, pattern, repl, flags=0, required=True):
    if not os.path.exists(path):
        results.append((label, "FILE MISSING: " + path)); return
    s = rd(path)
    new, n = re.subn(pattern, repl, s, flags=flags)
    if n == 0:
        results.append((label, "NOT FOUND (already fixed or different code)" if not required else "NOT FOUND - tell me"))
        return
    wr(path, new)
    results.append((label, "OK (%d change%s)" % (n, "" if n == 1 else "s")))

def find(name):
    for d, _, files in os.walk(java_root):
        if name in files:
            return os.path.join(d, name)
    return os.path.join(java_root, "MISSING_" + name)

manifest = os.path.join(main, "AndroidManifest.xml")
login = find("LoginActivity.java")
functions = find("Functions.java")

# F1 - backup off, cleartext off, network security config (S-02, network)
patch("F1a manifest: remove old cleartext attr", manifest,
      r'\s*android:usesCleartextTraffic="(true|false)"', "", required=False)
patch("F1b manifest: allowBackup=false + NSC + no cleartext", manifest,
      r'android:allowBackup="true"',
      'android:allowBackup="false"\n        android:networkSecurityConfig="@xml/network_security_config"\n'
      '        android:usesCleartextTraffic="false"')

# F2 - network security config files
wr(os.path.join(main, "res", "xml", "network_security_config.xml"),
   '<?xml version="1.0" encoding="utf-8"?>\n<network-security-config>\n'
   '    <base-config cleartextTrafficPermitted="false">\n'
   '        <trust-anchors><certificates src="system" /></trust-anchors>\n'
   '    </base-config>\n</network-security-config>\n')
wr(os.path.join(app, "src", "debug", "res", "xml", "network_security_config.xml"),
   '<?xml version="1.0" encoding="utf-8"?>\n<!-- TEST-ONLY: debug builds may use cleartext to the emulator host 10.0.2.2 -->\n'
   '<network-security-config>\n'
   '    <base-config cleartextTrafficPermitted="false">\n'
   '        <trust-anchors><certificates src="system" /></trust-anchors>\n'
   '    </base-config>\n'
   '    <domain-config cleartextTrafficPermitted="true">\n'
   '        <domain includeSubdomains="false">10.0.2.2</domain>\n'
   '    </domain-config>\n</network-security-config>\n')
results.append(("F2 network_security_config (main + debug override)", "OK (files written)"))

# F3 - minSdk 16 -> 21 (S-01)
patch("F3 minSdkVersion 16 -> 21", os.path.join(app, "build.gradle"),
      r'minSdkVersion\s+16', 'minSdkVersion 21')

# F4 - IMEI no longer collected (L-02)
patch("F4 stop reading IMEI", login,
      r'(try\s*\{\s*)?imei_num\s*=\s*ime\.getImei\(\);(\s*\}\s*catch\s*\(SecurityException e\)\s*\{\s*imei_num\s*=\s*"UNAVAILABLE";\s*\})?',
      'imei_num = "NOT_COLLECTED";')

patch("F4b imei_num never null", login,
      r'String imei_num;', 'String imei_num = "NOT_COLLECTED";', required=False)

# F5 - login no longer gated silently on READ_PHONE_STATE (L-01)
patch("F5a remove silent permission gate", login,
      r'if\s*\(checkSelfPermission\(Manifest\.permission\.READ_PHONE_STATE\)\s*!=\s*PackageManager\.PERMISSION_GRANTED\)\s*\{.*?return;\s*\}',
      '', flags=re.DOTALL)
patch("F5b drop READ_PHONE_STATE from requested list", login,
      r'^[ \t]*Manifest\.permission\.READ_PHONE_STATE,[ \t]*\r?\n', '', flags=re.MULTILINE)
patch("F5c manifest: drop READ_PHONE_STATE", manifest,
      r'[ \t]*<uses-permission android:name="android\.permission\.READ_PHONE_STATE"\s*/>\s*\r?\n', '')

# F6 - null-safe keyboard hiding (L-03)
patch("F6 hideSoftKeyboard null check", functions,
      r'inputMethodManager\.hideSoftInputFromWindow\(\s*activity\.getCurrentFocus\(\)\.getWindowToken\(\),\s*0\);',
      'android.view.View focus = activity.getCurrentFocus();\n'
      '        if (focus != null && inputMethodManager != null) {\n'
      '            inputMethodManager.hideSoftInputFromWindow(focus.getWindowToken(), 0);\n'
      '        }')

# F7 - logging replaced by a helper that logs nothing (G-01)
wr(os.path.join(java_root, "com", "ankit", "library_management", "helper", "AppLog.java"),
   'package com.ankit.library_management.helper;\n\n'
   '/** Replacement for android.util.Log. Responses and personal data are never written to logcat. */\n'
   'public final class AppLog {\n'
   '    private AppLog() {}\n'
   '    public static void d(String tag, String msg) {}\n'
   '    public static void i(String tag, String msg) {}\n'
   '    public static void v(String tag, String msg) {}\n'
   '    public static void w(String tag, String msg) {}\n'
   '    public static void e(String tag, String msg) {}\n'
   '    public static void e(String tag, String msg, Throwable t) {}\n'
   '}\n')
count_files = count_calls = 0
for d, _, files in os.walk(java_root):
    for fn in files:
        if not fn.endswith(".java") or fn == "AppLog.java":
            continue
        p = os.path.join(d, fn)
        s = rd(p)
        new, n = re.subn(r'\bLog\.(d|e|i|v|w)\(', r'AppLog.\1(', s)
        if n:
            new = re.sub(r'^(package [^;]+;)', r'\1\n\nimport com.ankit.library_management.helper.AppLog;', new, count=1, flags=re.MULTILINE)
            wr(p, new)
            count_files += 1; count_calls += n
results.append(("F7 Log.* -> AppLog.*", "OK (%d calls in %d files)" % (count_calls, count_files)))

# F8 - booking/return code from SecureRandom (code-review finding C-01)
c = 0
for d, _, files in os.walk(java_root):
    for fn in files:
        if fn.endswith(".java"):
            p = os.path.join(d, fn)
            s = rd(p)
            new, n = re.subn(r'new\s+Random\(\)\.nextInt', 'new java.security.SecureRandom().nextInt', s)
            if n:
                wr(p, new); c += n
results.append(("F8 Random -> SecureRandom", "OK (%d places)" % c if c else "NOT FOUND - tell me"))

# T1 - TEST-ONLY: point the app at the local mock backend
patch("T1 (TEST-ONLY) MAIN_URL -> http://10.0.2.2:8080/", functions,
      r'MAIN_URL\s*=\s*"[^"]*";', 'MAIN_URL = "http://10.0.2.2:8080/";')

print("\n=== RESULTS ===")
for label, status in results:
    print("%-55s %s" % (label, status))

print("\n=== LEFTOVER CHECK (should be empty or harmless) ===")
for d, _, files in os.walk(java_root):
    for fn in files:
        if fn.endswith(".java"):
            for i, line in enumerate(rd(os.path.join(d, fn)).splitlines(), 1):
                if re.search(r'getImei|getDeviceId|\bandroid\.util\.Log\.', line):
                    print("%s:%d: %s" % (fn, i, line.strip()))
print("done")
