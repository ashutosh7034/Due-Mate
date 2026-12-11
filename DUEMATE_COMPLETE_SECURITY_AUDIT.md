# DueMate — Complete Security & OWASP MASVS Audit

**Audit Date:** December 5, 2026  
**Application:** DueMate (`com.deadline.deadline`, v1.0.0+1, Target SDK 36)  
**Framework:** Flutter 3.47.5 / Dart 3.13.4 / Drift SQLite / Riverpod

---

## 1. Executive Summary
A full-repository security audit was conducted across Dart source (`lib/`), tests (`test/`), Android native/Gradle/manifest files (`android/`), build scripts (`scripts/`), and compiled release artifacts (`release/DueMate-PlayStore-Release.aab`, `release/DueMate-Release.apk`).

All **Critical** and **High** code-level vulnerabilities identified during the audit were remediated and verified via automated tests (`231/231` passing), static analysis (`0` issues), formatting (`108` files clean), and cryptographic signature checks on the final release artifacts.

---

## 2. OWASP MASVS / Mobile Top 10 Assessment

| MASVS Domain | Status | Findings & Controls |
|---|---|---|
| **MASVS-STORAGE (Data Storage)** | **PASS (Remediated)** | Plaintext local password storage eliminated (`SEC-01` fixed with PBKDF2-HMAC-SHA256 + random 16-byte salt). `android:allowBackup="false"` set (`SEC-05`). SQLite/Drift uses parameterized queries (`SEC-07`). |
| **MASVS-CRYPTO (Cryptography)** | **PASS (Remediated)** | Uses `Random.secure()` for 16-byte salts and 10,000-iteration PBKDF2-HMAC-SHA256 via `package:crypto`, plus constant-time hash comparison (`_constantTimeEquals`). No custom crypto or hardcoded keys. |
| **MASVS-AUTH (Authentication & Session)** | **PASS (Remediated)** | Fake "Forgot Password?" email reset removed in offline mode (`SEC-02`). Real `deleteAccount()` flow implemented (`SEC-03`). |
| **MASVS-NETWORK (Network Communication)** | **PASS** | No cleartext HTTP endpoints used by app logic; no WebViews present. |
| **MASVS-PLATFORM (Android Platform)** | **PASS (Remediated)** | `USE_EXACT_ALARM` removed (`SEC-04`); `SCHEDULE_EXACT_ALARM` retained with graceful fallback. All notification/boot receivers `exported="false"`. |
| **MASVS-CODE (Code Quality & Debug Removal)** | **PASS (Remediated)** | Diagnostics screen, test-notification triggers, hidden 7-tap gesture, debug routes, and sample/reset controls removed or strictly gated behind `kDebugMode` (`SEC-06`). |
| **MASVS-RESILIENCE** | **Informational** | `isMinifyEnabled = false` in `android/app/build.gradle.kts` (intentional to avoid aggressive obfuscation breaking Drift/plugins before crash-reporting integration). |

---

## 3. Baseline & Final Artifact Integrity
- **Signing Key:** `android/app/duemate-upload.jks` (PKCS12, alias `duemate_upload`, RSA 2048-bit, SHA-256 cert fingerprint `A5:BE:E2:36:DD:B1:1A:87:1A:CB:40:CD:01:AF:4B:24:7A:4F:AB:17:8A:BB:75:8D:50:34:55:50:F1:D5:7B:2B`).
- **Final Signed AAB:** `release/DueMate-PlayStore-Release.aab` (`68,471,278 bytes`, SHA-256 `0EE42FB719C7C376F5A9064930019452DFDAB76A7C41C8ACFBEF8607448E6F88`).
- **Final Signed APK:** `release/DueMate-Release.apk` & `apk/DueMate-Latest.apk` (`72,177,722 bytes`, SHA-256 `D693654470B56017FD0B15986A2E52955FE243C3CB24C71288CBF22EF57E6916`).
- **Historical APKs:** All 3 backups in `apk/` preserved unchanged.
