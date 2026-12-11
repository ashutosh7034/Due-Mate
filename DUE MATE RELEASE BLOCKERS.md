# DueMate — Release Blockers & Issue Tracker

**Audit Date:** December 3, 2026

---

## Summary by Severity

| Severity | Count | Resolved in This Pass | Remaining |
|---|---|---|---|
| **BLOCKER** | 4 | 1 | **3** |
| **HIGH** | 4 | 1 | **3** |
| **MEDIUM** | 3 | 1 | **2** |
| **LOW** | 2 | 0 | **2** |

---

## BLOCKER Issues (Must Fix / Resolve Before Public Launch)

### B-1: Plaintext Password Storage & Fake Password Reset in Production Auth Fallback
- **File:** `lib/core/auth/auth_service.dart` (lines 103-122, 245-256, 368-376), `lib/features/auth/login_screen.dart` (lines 51-106)
- **Problem:** `Firebase.initializeApp()` is never called and `android/app/google-services.json` is absent. In production, `AuthService` always falls back to local `SharedPreferences` (`duemate_registered_accounts`), storing user passwords in **plaintext**. Additionally, "Forgot Password?" tells users a reset email was sent while performing no action in local mode.
- **User Impact:** Severe security/privacy risk (plaintext passwords in local app storage) and broken/misleading password recovery flow.
- **Recommended Fix:** Either (A) add `google-services.json` + `Firebase.initializeApp()` to activate real Firebase Auth, OR (B) make local usage account-free (optional profile) or hash local credentials with a cryptographic salt and remove/replace the email reset dialog.
- **Implemented?** **No** (Major architectural/product decision — flagged before changing).
- **Test Evidence:** Verified by code inspection and `grep` across `lib/` & `android/`.

### B-2: Missing In-App Account Deletion Flow
- **File:** `lib/features/profile/profile_screen.dart` (lines 130-173), `lib/app.dart` (lines 159-161)
- **Problem:** The app requires account registration/sign-in (`LoginScreen` / `RegisterScreen`) to enter `AppShell`, but `ProfileScreen` only provides `Sign Out` and has no `Delete Account` feature.
- **User Impact:** Violates Google Play's User Data / Account Deletion policy; causes automatic Play Console review rejection.
- **Recommended Fix:** Add a `Delete Account` flow in `ProfileScreen` (with confirmation dialog) that deletes the user's account credentials and associated tasks, or remove the mandatory auth wall if DueMate is strictly an offline-first local app.
- **Implemented?** **No** (Tied to B-1 product decision).
- **Test Evidence:** Inspected `profile_screen.dart` and `auth_service.dart`.

### B-3: `USE_EXACT_ALARM` Google Play Policy Eligibility Review
- **File:** `android/app/src/main/AndroidManifest.xml` (lines 10-11)
- **Problem:** Declares both `SCHEDULE_EXACT_ALARM` and `USE_EXACT_ALARM`. Google Play strictly limits `USE_EXACT_ALARM` to **Alarm clock/timer** and **Calendar** apps. Task/to-do reminder apps are frequently rejected if Play reviewers classify them outside those two categories.
- **User Impact:** Risk of Google Play review rejection.
- **Recommended Fix:** Review Google Play's Exact Alarm policy eligibility. If DueMate is classified as a general task/reminder app rather than a calendar/alarm clock, restrict `SCHEDULE_EXACT_ALARM` (`maxSdkVersion="32"` or user-granted on Android 13+) and remove `USE_EXACT_ALARM`, OR prepare a strong Play Console declaration showing DueMate's core alarm/calendar functionality.
- **Implemented?** **No** (Flagged for review per Phase 5 rule: *"If eligibility is uncertain, flag it for review instead of silently changing the manifest"*).
- **Test Evidence:** Verified in merged `AndroidManifest.xml` lines 20-21.

### B-4: Notification Diagnostics & Test Notification Screen Exposed to Ordinary Users
- **File:** `lib/features/profile/profile_screen.dart` (lines 93-98), `lib/features/profile/notification_settings_screen.dart` (lines 94-106), `lib/features/profile/about_screen.dart`
- **Problem:** `NotificationDiagnosticsScreen` (including "Send test notification immediately", raw Android channels, and pending OS alarm count) was directly exposed in Profile and Notification Settings in release builds.
- **User Impact:** Confuses normal users with internal developer/QA controls.
- **Recommended Fix:** Hide `NotificationDiagnosticsScreen` from normal navigation in release builds (`kDebugMode`) while keeping a deliberate developer-only trigger (7 taps on Version in `AboutScreen`).
- **Implemented?** **Yes** (Low-risk Phase 2 fix implemented and verified).
- **Test Evidence:** Verified via `flutter analyze` and `flutter test` after edit.

---

## HIGH Issues (Strongly Recommended Before Launch)

### H-1: Unused `cloud_firestore` Dependency Increasing App Size & Manifest Surface
- **File:** `pubspec.yaml` (line 32)
- **Problem:** `cloud_firestore: ^5.6.5` has 0 imports in `lib/` yet merges `FirestoreRegistrar`, `READ_GSERVICES`, `INTERNET`, and `ACCESS_NETWORK_STATE` into the release manifest.
- **User Impact:** Unnecessary binary bloat and broader Play Data Safety footprint.
- **Recommended Fix:** Remove `cloud_firestore` from `pubspec.yaml` if cloud sync is not implemented in v1.0.0.
- **Implemented?** **No** (Dependency removal deferred until Firebase auth decision B-1).

### H-2: Privacy Policy Not Yet Hosted at a Public HTTPS URL
- **File:** `release/PRIVACY_POLICY_DRAFT.md`, `lib/features/profile/about_screen.dart`
- **Problem:** Privacy policy exists only as a local markdown draft; Play Console requires a live public HTTPS URL, and `AboutScreen` does not yet link to it.
- **User Impact:** Cannot publish Play Store listing or complete Data Safety form without a live URL.
- **Recommended Fix:** Host `PRIVACY_POLICY_DRAFT.md` (e.g., GitHub Pages or site) and add the URL to Play Console and `AboutScreen`.
- **Implemented?** **No** (Requires external hosting URL).

### H-3: Unguarded `debugPrint` Logging in `TaskController`
- **File:** `lib/providers/task_controller.dart` (lines 273, 278, 327)
- **Problem:** `debugPrint` logged `task.id`, errors, and stack traces unconditionally in release builds.
- **User Impact:** Unnecessary error/stack-trace output in release Android logcat.
- **Recommended Fix:** Wrap `debugPrint` calls with `if (kDebugMode)`.
- **Implemented?** **Yes** (Low-risk Phase 6 fix implemented).

### H-4: Real-Device Physical QA Pending (Doze, Reboot Recovery, Android 14+ Revocation)
- **File:** `release/RELEASE_CHECKLIST.md`
- **Problem:** Automated tests mock OS channels (`FakeNotificationService`); physical Android 11/13/14+ hardware verification of `BOOT_COMPLETED`, Doze mode alarm timing, timezone changes, and `release/DueMate-Release.apk` upgrade/install has not been run on a connected device.
- **User Impact:** Unknown OEM battery-optimization behavior on real hardware.
- **Recommended Fix:** Install `release/DueMate-Release.apk` on a physical Android 13/14+ device and complete all 15 QA workflows in `DUE MATE QA TEST RESULTS.md`.
- **Implemented?** **No** (No physical device attached to environment).

---

## MEDIUM Issues

### M-1: Regular Users Lacked Exact Alarm Status on Notification Settings Screen
- **File:** `lib/features/profile/notification_settings_screen.dart`
- **Problem:** Once `NotificationDiagnosticsScreen` was hidden from normal users, ordinary users had no UI in `NotificationSettingsScreen` to see if exact alarms were restricted or grant exact alarm permission.
- **Recommended Fix:** Add an exact-alarm status banner with an "Allow exact alarms" button inside `_PermissionBanner` on `NotificationSettingsScreen`.
- **Implemented?** **Yes** (Implemented and verified).

### M-2: Redundant "Account Profile" Tile on `ProfileScreen`
- **File:** `lib/features/profile/profile_screen.dart` (lines 51-52, 117-123)
- **Problem:** Both the edit icon on `_UserHeader` and the `Account Profile` tile open the same display-name dialog.
- **Recommended Fix:** Consolidate or repurpose `Account Profile` once Delete Account (B-2) is added.
- **Implemented?** **No**.

### M-3: Missing Play Store Graphic Assets (Feature Graphic & Phone Screenshots)
- **Problem:** 1024x500 feature graphic and 2-8 phone screenshots are not yet generated.
- **Implemented?** **No** (Requires manual capture/design).

---

## LOW Issues

### L-1: Unused `cupertino_icons` Dependency
- **File:** `pubspec.yaml` (line 17)
- **Problem:** `cupertino_icons` has 0 imports in `lib/`.
- **Implemented?** **No**.

### L-2: Hardcoded `AppConstants.appVersion`
- **File:** `lib/core/constants/app_constants.dart` (line 7)
- **Problem:** Version `'1.0.0'` is hardcoded in Dart instead of fetched dynamically, requiring manual sync on future version bumps.
- **Implemented?** **No**.
