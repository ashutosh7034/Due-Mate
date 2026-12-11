# DueMate — Security & Regression Test Results

**Audit Date:** December 5, 2026  
**Build Pipeline:** `scripts/build_production_release.ps1`

---

## 1. Executed Checks & Actual Results

| Check | Command | Result |
|---|---|---|
| **Dependency Resolution** | `flutter pub get` | **PASS** (removed unused `cloud_firestore`, added `crypto`) |
| **Code Formatting** | `dart format --set-exit-if-changed lib test` | **PASS** (`108` files checked, `0` changed) |
| **Static Analysis** | `flutter analyze` | **PASS** (`No issues found!`) |
| **Automated Test Suite** | `flutter test` | **PASS** (**231 / 231 tests passed**) |
| **Security Unit Tests** | `test/unit/security_remediation_test.dart` | **PASS** (PBKDF2 salted hashing, no plaintext password in prefs, no fake password reset, `deleteAccount()`, malformed backup JSON rejection) |
| **Secret Scanning** | PowerShell scan of `lib/`, `android/app/src/`, `scripts/` | **PASS** (0 hardcoded API keys, private keys, or credentials) |
| **Release AAB Build** | `flutter build appbundle --release` | **PASS** (`68,471,278 bytes`, signed & verified via `keytool`) |
| **Release APK Build** | `flutter build apk --release` | **PASS** (`72,177,722 bytes`, APK Signature Scheme v2 verified via `apksigner`) |
| **Manifest & Badging Audit** | `aapt dump badging` & merged `AndroidManifest.xml` | **PASS** (`targetSdkVersion='36'`, `allowBackup='false'`, `USE_EXACT_ALARM` removed, `debuggable` absent) |

## 2. Checks Not Executed (Unavailable in Local Environment)
- **Physical Android Device Penetration / Runtime QA:** No physical Android 13/14+ device was attached in this environment; device-specific Doze mode, `BOOT_COMPLETED` reboot recovery, and live Play Store install upgrade checks remain to be executed on physical hardware before public production rollout.
