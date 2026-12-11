# DueMate — Android Permission & Manifest Security Audit

**Audit Date:** December 5, 2026  
**Inspected:** `android/app/src/main/AndroidManifest.xml`, `build/app/intermediates/merged_manifests/release/processReleaseManifest/AndroidManifest.xml`, `aapt dump badging release/DueMate-Release.apk`

---

## 1. Permissions Audit (Merged Release Manifest)

| Permission | Declared By | Required? | Justification & Behavior |
|---|---|---|---|
| `android.permission.POST_NOTIFICATIONS` | App Manifest | **Yes** | Required on Android 13+ (API 33+) to display task reminders and deadline alerts. Requested after user explanation in `OnboardingScreen` / `NotificationPermissionCoordinator`. |
| `android.permission.VIBRATE` | App Manifest | **Yes** | Required for vibration patterns on reminder and alarm notification channels. |
| `android.permission.RECEIVE_BOOT_COMPLETED` | App Manifest | **Yes** | Required for `ScheduledNotificationBootReceiver` to reschedule pending alarms after reboot or app update. |
| `android.permission.SCHEDULE_EXACT_ALARM` | App Manifest | **Yes** | Used on Android 12+ (API 31+) for to-the-minute reminder scheduling. When denied on Android 13+, `NotificationService._scheduleMode()` falls back cleanly to `inexactAllowWhileIdle`. |
| `android.permission.INTERNET` | `firebase_auth` / `firebase_core` | Conditional | Merged by Firebase Auth SDK for optional cloud sign-in. Core app works 100% offline. |
| `android.permission.ACCESS_NETWORK_STATE` | `firebase_auth` / `firebase_core` | Conditional | Merged by Firebase Auth SDK. |
| `com.google.android.providers.gsf.permission.READ_GSERVICES` | `firebase_core` / Play Services | Transitive | Merged by Firebase Core / Play Services Auth. |
| `USE_EXACT_ALARM` | **REMOVED** | No | **Removed** during this audit to avoid Google Play policy rejection (restricted to Alarm Clock and Calendar apps). |
| `USE_FULL_SCREEN_INTENT` | **Not Present** | No | Not declared; `AlarmScreen` is an in-app route opened on notification tap. |

---

## 2. Application & Component Hardening
- `android:allowBackup="false"` explicitly set on `<application>`.
- `android:debuggable` is **not set** (verified false in release APK).
- `MainActivity` is `exported="true"` with `MAIN`/`LAUNCHER` intent filter (`singleTop`).
- `ScheduledNotificationReceiver`, `ScheduledNotificationBootReceiver`, `ActionBroadcastReceiver`, `ImagePickerFileProvider`, and `FirebaseInitProvider` are all `exported="false"`.
- `compileSdk = 36`, `targetSdk = 36`, `minSdk = 24`.
