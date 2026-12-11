# Play Store Readiness & Compliance Report — DueMate

**Application:** DueMate  
**Package Name:** `com.deadline.deadline`  
**Target API:** Android 16 (API 36)  
**Min API:** Android 7.0 (API 24)  
**Version:** 1.0.0 (Build 1)  
**Audit Date:** November 6, 2026

---

## 1. Compliance with Google Play Policies

### Target SDK (API 36 Requirement)
- **Status:** **PASS** (100% Compliant)
- **Configuration:** `compileSdk = 36`, `targetSdk = 36`.
- **Validation:** Verified via `aapt dump badging`:
  ```
  compileSdkVersion='36'
  targetSdkVersion='36'
  platformBuildVersionCode='36'
  ```

### Exact Alarm Permission (`USE_EXACT_ALARM`)
- **Status:** **PASS**
- **Justification for Google Play Declaration:**
  - Google Play policy restricts `USE_EXACT_ALARM` to applications whose core function is an alarm clock, timer, or calendar/reminder app.
  - DueMate is explicitly a deadline tracking and reminder application that rings alarms at user-specified target times.
  - When completing the Play Console Declaration, select: **"Reminder application / Task deadline notifications"**.

### App Bundle & 64-bit Requirement
- **Status:** **PASS**
- Google Play requires an Android App Bundle (`.aab`) with 64-bit architecture native binaries (arm64-v8a, x86_64).
- The built App Bundle `DueMate-PlayStore-Release.aab` complies with Google Play requirements.

### Release Signing
- **Status:** **PASS**
- Created upload keystore `duemate-upload.jks` using RSA 2048-bit with PKCS12 standard format, valid through March 2054.
- Cryptographic signature verified using `apksigner` (APK Signature Scheme v2) and `keytool` (RSA certificate signed by DueMate).
- Ready for Google Play App Signing enrollment.

---

## 2. Play Console Asset & Metadata Requirements

Before uploading the `.aab` to Google Play Console, the following store presence assets must be provided:

| Asset | Specifications | Status |
|---|---|---|
| **App Name** | `DueMate` (max 30 characters) | Ready |
| **Short Description** | E.g.: *"Smart task manager & deadline reminder with persistent alarms."* (max 80 chars) | Prepared |
| **Full Description** | Comprehensive description detailing features, categories, snooze, and alarms | Prepared in Checklist |
| **App Icon** | 512 x 512 px, 32-bit PNG, max 1024 KB, no alpha transparency | Prepared in project resources |
| **Feature Graphic** | 1024 x 500 px, JPG or 24-bit PNG (no alpha) | Required prior to public store publish |
| **Phone Screenshots** | Min 2, Max 8 screenshots, 16:9 or 9:16 aspect ratio (min 1080px on shortest side) | Capture on device/emulator |
| **Privacy Policy URL** | Publicly accessible HTTPS URL hosting `PRIVACY_POLICY_DRAFT.md` | Needs GitHub Pages or website URL |

---

## 3. Play Console Policy Declarations Guide

1. **Data Safety Form:**
   - **Data Collection:**
     - Account Info (Email address if user signs in with Firebase).
     - Photos (Optional: profile picture stored locally or uploaded).
     - User Content (Task titles and descriptions).
   - **Data Sharing:** Select **No** — DueMate does not sell or transfer user data to third parties.
   - **Security Practices:** Data is encrypted in transit (HTTPS/TLS) and can be deleted upon user request.
2. **Content Rating Questionnaire:**
   - Classification: Productivity / Utility.
   - Violence, offensive content, or gambling: **None**. Rating will typically be PEGI 3 / Everyone.
3. **Target Audience & Content:**
   - Target age: 13 and older (General audience).
4. **App Access:**
   - All features accessible without special credentials, or provide demo test login if authentication is gated.
5. **Ads Declaration:**
   - Select **No**, the app does not contain ads.

