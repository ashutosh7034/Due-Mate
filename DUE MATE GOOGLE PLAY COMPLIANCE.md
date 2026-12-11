# DueMate — Google Play Compliance Audit

**Audit Date:** December 3, 2026  
**Package Name:** `com.deadline.deadline`  
**Version:** `1.0.0+1`  
**Target SDK:** `36` (Android 16) | **Min SDK:** `24` (Android 7.0) | **Compile SDK:** `36`

---

## 1. Merged Release AndroidManifest.xml Audit

Inspected `build/app/intermediates/merged_manifests/release/processReleaseManifest/AndroidManifest.xml`.

### Declared Permissions

| Permission | Source | Required? | Purpose & Code Location | Google Play Compliance Status |
|---|---|---|---|---|
| `android.permission.POST_NOTIFICATIONS` | `android/app/src/main/AndroidManifest.xml` | **Yes** | Displays task reminders, deadline alerts, and overdue nudges on Android 13+ (`NotificationService.requestPermissions()`). | **Compliant** (Runtime opt-in via `OnboardingScreen` & `NotificationPermissionCoordinator`). |
| `android.permission.VIBRATE` | `android/app/src/main/AndroidManifest.xml` | **Yes** | Haptic vibration patterns for `deadlineAlerts`, `taskReminders`, `overdueTasks`, and `alarmSoundVibration` channels. | **Compliant** (Normal install-time permission). |
| `android.permission.RECEIVE_BOOT_COMPLETED` | `android/app/src/main/AndroidManifest.xml` | **Yes** | Triggers `ScheduledNotificationBootReceiver` to restore scheduled reminders after reboot or app update. | **Compliant**. |
| `android.permission.SCHEDULE_EXACT_ALARM` | `android/app/src/main/AndroidManifest.xml` | **Yes (API 31-32 / fallback)** | Exact alarm scheduling on Android 12+ via `AlarmManager`. Handled gracefully if denied by falling back to `AndroidScheduleMode.inexactAllowWhileIdle`. | **Compliant** (Requires Play Console policy note if targeting API 33+ without `USE_EXACT_ALARM`). |
| `android.permission.USE_EXACT_ALARM` | `android/app/src/main/AndroidManifest.xml` | **FLAGGED FOR REVIEW** | Grants install-time exact alarm permission on Android 13+ (API 33+). | **BLOCKER / REVIEW REQUIRED** — Google Play strictly limits `USE_EXACT_ALARM` to **Alarm clock/timer** and **Calendar** apps. Generic task/reminder apps face rejection unless justified as a calendar/alarm app in Play Console. |
| `android.permission.INTERNET` | Merged from `firebase_auth` / `cloud_firestore` | **Conditional** | Only needed if Firebase Auth / cloud sync is active. Currently Firebase is unconfigured (`google-services.json` absent). | **Review** — Remove unused `cloud_firestore` dependency if offline-only, or configure Firebase properly. |
| `android.permission.ACCESS_NETWORK_STATE` | Merged from `firebase_auth` / `cloud_firestore` | **Conditional** | Network state check for Firebase SDKs. | **Review** (same as above). |
| `com.google.android.providers.gsf.permission.READ_GSERVICES` | Merged from `cloud_firestore` / Play Services | **No (Unused)** | Merged automatically because `cloud_firestore` is in `pubspec.yaml` despite 0 imports in `lib/`. | **HIGH** — Remove `cloud_firestore` from `pubspec.yaml` to eliminate unused SDK surface. |
| `USE_FULL_SCREEN_INTENT` | **Not declared** | No | `AlarmScreen` is an in-app `MaterialPageRoute` opened on notification tap. | **Compliant** (Avoids Android 14+ full-screen intent Play Store restrictions). |

---

## 2. Background Services & Receivers Audit

Inspected `AndroidManifest.xml` receivers:
- `com.dexterous.flutterlocalnotifications.ScheduledNotificationReceiver` (`exported="false"`) — delivers scheduled alarms.
- `com.dexterous.flutterlocalnotifications.ScheduledNotificationBootReceiver` (`exported="false"`) — listens for `BOOT_COMPLETED`, `MY_PACKAGE_REPLACED`, `QUICKBOOT_POWERON`, `com.htc.intent.action.QUICKBOOT_POWERON`.
- `com.dexterous.flutterlocalnotifications.ActionBroadcastReceiver` (`exported="false"`) — processes notification actions.
- All three receivers are `exported="false"`, preventing external intent spoofing.

---

## 3. Privacy, Firebase, Account & Data Safety Audit

1. **Firebase Configuration Mismatch (BLOCKER):**
   - `firebase_core` and `firebase_auth` are in `pubspec.yaml` and imported in `lib/core/auth/auth_service.dart`.
   - `Firebase.initializeApp()` is **never called** in `lib/`, and `android/app/google-services.json` **does not exist**.
   - Therefore, `Firebase.apps.isNotEmpty` is always `false`, and all production users hit the local `SharedPreferences` fallback which stores **plaintext passwords** (`duemate_registered_accounts`).
2. **Account Deletion Policy (BLOCKER):**
   - Because `DueMateApp` gates the entire app behind `LoginScreen` / `RegisterScreen` (`lib/app.dart:159-161`), Google Play's **Account Deletion Policy** mandates an in-app **Delete Account** flow (and web deletion request URL if accounts are cloud-backed). Currently, `ProfileScreen` only has `Sign Out` and no `Delete Account` option.
3. **Privacy Policy URL (BLOCKER for Production Listing):**
   - `release/PRIVACY_POLICY_DRAFT.md` is drafted locally, but must be hosted on a public HTTPS URL and linked in Play Console + in-app (`AboutScreen` / `RegisterScreen`).
4. **Notification Permission Denial Handling:**
   - Verified in `NotificationPermissionCoordinator` and `NotificationService._scheduleMode()`: denying `POST_NOTIFICATIONS` or revoking `SCHEDULE_EXACT_ALARM` never crashes the app. Exact alarm denial gracefully degrades to `AndroidScheduleMode.inexactAllowWhileIdle`, and `NotificationSettingsScreen` now surfaces an explicit banner with an "Allow exact alarms" button.

---

## 4. Target API, 64-bit & Signing Verification

- `compileSdk = 36`, `targetSdk = 36` (Meets post-August 31, 2026 Google Play API 36 requirement).
- `minSdk = 24` (Android 7.0).
- Signing verified on existing `release/DueMate-PlayStore-Release.aab` and `release/DueMate-Release.apk` using PKCS12 keystore `android/app/duemate-upload.jks` (SHA-256 cert fingerprint `A5:BE:E2:36:DD:B1:1A:87:1A:CB:40:CD:01:AF:4B:24:7A:4F:AB:17:8A:BB:75:8D:50:34:55:50:F1:D5:7B:2B`).
