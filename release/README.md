# DueMate — Release Directory

This directory contains production release artifacts, audit documentation, and deployment guides for **DueMate**.

---

## 1. Release Deliverables

| Artifact / File | Description | Purpose |
|---|---|---|
| [`DueMate-PlayStore-Release.aab`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/DueMate-PlayStore-Release.aab) | **Signed Production Android App Bundle** | Primary upload file for Google Play Console |
| [`DueMate-Release.apk`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/DueMate-Release.apk) | **Signed Production Standalone APK** | Direct device testing, manual QA, and sideloading |
| [`RELEASE_BUILD_REPORT.md`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/RELEASE_BUILD_REPORT.md) | Technical build report with checksums and test logs | Build audit & verification trail |
| [`PLAY_STORE_READINESS_REPORT.md`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/PLAY_STORE_READINESS_REPORT.md) | Policy compliance and API 36 readiness audit | Store review preparation |
| [`RELEASE_CHECKLIST.md`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/RELEASE_CHECKLIST.md) | Step-by-step submission checklist & device QA guide | Release execution |
| [`PRIVACY_POLICY_DRAFT.md`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/PRIVACY_POLICY_DRAFT.md) | Full privacy policy drafted specifically for DueMate | Required for Play Console store listing |

---

## 2. Re-building Release Artifacts

To execute the automated build, test, and release verification pipeline locally at any time:
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\build_production_release.ps1
```
This executes dependency resolution, code formatting validation, static analysis, all 227 tests, and signed packaging for both AAB and APK.

