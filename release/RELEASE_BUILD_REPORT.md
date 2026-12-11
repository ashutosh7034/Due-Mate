# Release Build Report — DueMate

**Application Name:** DueMate  
**Application ID:** `com.deadline.deadline`  
**Version:** 1.0.0+1  
**Build Date:** November 6, 2026  
**Pipeline Script:** [`scripts/build_production_release.ps1`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/scripts/build_production_release.ps1)

---

## 1. Verified Release Artifacts

| Target Artifact | Source Location | Published Location | File Size | SHA-256 Checksum |
|---|---|---|---|---|
| **Google Play App Bundle** | `build/app/outputs/bundle/release/app-release.aab` | [`release/DueMate-PlayStore-Release.aab`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/DueMate-PlayStore-Release.aab) | **70,896,724 bytes** (~67.6 MB) | `A95B8D526FEF2D838E04F6C2DCC3FD89754ADCC8E11CED6E7B04CF41DD38E7DA` |
| **Production Release APK** | `build/app/outputs/flutter-apk/app-release.apk` | [`release/DueMate-Release.apk`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/DueMate-Release.apk) | **74,583,730 bytes** (~71.1 MB) | `3969303B5C0AF6E10312C0F70B4BA32DD9C67E49CE6D71E8A184CF15F3CB6DD5` |
| **Latest Active APK** | `build/app/outputs/flutter-apk/app-release.apk` | [`apk/DueMate-Latest.apk`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/apk/DueMate-Latest.apk) | **74,583,730 bytes** (~71.1 MB) | `3969303B5C0AF6E10312C0F70B4BA32DD9C67E49CE6D71E8A184CF15F3CB6DD5` |

---

## 2. Release Signing Verification

- **Keystore Type:** PKCS12
- **Key Alias:** `duemate_upload`
- **Algorithm:** RSA 2048-bit with SHA256withRSA
- **Certificate Validity:** November 06, 2026 to March 24, 2054 (10,000 days)
- **Signer Distinguished Name:** `CN=DueMate, OU=Mobile, O=DueMate, L=NewDelhi, ST=Delhi, C=IN`
- **Certificate Fingerprints:**
  - **SHA-1:** `FA:1A:B8:8F:85:C1:E5:42:4A:70:B3:E0:0E:21:C4:54:89:FE:E0:BD`
  - **SHA-256:** `A5:BE:E2:36:DD:B1:1A:87:1A:CB:40:CD:01:AF:4B:24:7A:4F:AB:17:8A:BB:75:8D:50:34:55:50:F1:D5:7B:2B`
- **Verification Commands Executed:**
  - `apksigner.bat verify --verbose --print-certs build\app\outputs\flutter-apk\app-release.apk` -> **PASS (Signature Scheme v2 verified)**
  - `keytool -printcert -jarfile build\app\outputs\bundle\release\app-release.aab` -> **PASS (Signer #1 certificate verified)**

---

## 3. Platform & Target SDK Verification

- **Flutter Version:** 3.47.5 (Channel stable)
- **Dart Version:** 3.13.4
- **Java Runtime:** OpenJDK 17.0.3.0.6-1 / Java SE 25 LTS
- **Gradle Version:** 9.3.1
- **Android Gradle Plugin (AGP):** 9.1.0
- **Android Compile SDK:** 36 (Android 16)
- **Android Target SDK:** 36 (Android 16)
- **Android Min SDK:** 24 (Android 7.0)
- **Verification (`aapt dump badging`):**
  - `package: name='com.deadline.deadline' versionCode='1' versionName='1.0.0'`
  - `targetSdkVersion:'36'`
  - `sdkVersion:'24'`
  - `application-label:'DueMate'`

---

## 4. Test Suite and Static Analysis Results

1. **Dart Code Formatting:**
   - Command: `dart format --set-exit-if-changed lib test`
   - Result: Formatted 107 files (0 changed) — **100% compliant**.
2. **Static Code Analysis:**
   - Command: `flutter analyze`
   - Result: **0 issues found** (0 errors, 0 warnings, 0 hints).
3. **Automated Unit & Widget Tests:**
   - Command: `flutter test`
   - Result: **All 227 tests passed** (0 failures).

---

## 5. Historical Backups Preservation Audit

The three historical backup APKs were audited immediately following the production build to ensure complete preservation:

| Backup File Name | Size (Bytes) | SHA-256 Hash | Integrity Status |
|---|---|---|---|
| `DueMate-previous-working-backup.apk` | 195,494,866 | `908E51B6BB15184931B2F642B682343C891B280CE17A968A08D55A098EE14E8F` | **Preserved (Bit-identical)** |
| `DueMate-V3-combined-debug.apk` | 172,384,347 | `79F8BDF8835C070E49290867E9168794CCAE9578C73E5EDF596B3F1AF8CC42F9` | **Preserved (Bit-identical)** |
| `DueMate-V3-debug.apk` | 172,384,347 | `74E5C267D1098294EA7391CD66494279F6547DC272053F5B6875E265D0032B07` | **Preserved (Bit-identical)** |

