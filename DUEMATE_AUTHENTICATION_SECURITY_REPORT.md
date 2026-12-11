# DueMate — Authentication Security Report

**Audit Date:** December 5, 2026  
**Files Audited:** `lib/core/auth/auth_service.dart`, `lib/core/auth/auth_user.dart`, `lib/providers/auth_provider.dart`, `lib/features/auth/login_screen.dart`, `lib/features/auth/register_screen.dart`, `lib/features/profile/profile_screen.dart`, `lib/app.dart`

---

## 1. Architecture & Configuration Findings
- **Firebase Auth Status:** `firebase_core` and `firebase_auth` are present in `pubspec.yaml`, but `Firebase.initializeApp()` is not called and `android/app/google-services.json` is absent. Therefore `AuthService.isCloudAuthEnabled` (`_useFirebaseAuth`) is `false` in the current offline-first release build.
- **Local Authentication Security (Remediated):**
  - **Before:** Passwords were stored in plaintext in `SharedPreferences` (`duemate_registered_accounts`).
  - **After:** Every registered account generates a fresh 16-byte cryptographic salt via `Random.secure()` and derives `passwordHash` using 10,000 iterations of PBKDF2-HMAC-SHA256 (`package:crypto`), verified with constant-time comparison (`_constantTimeEquals`).
- **Fake Password Reset Removed (Remediated):**
  - `LoginScreen` hides the "Forgot Password?" button when `!isCloudAuthEnabled`.
  - `AuthService.sendPasswordReset()` returns a clear failure message in offline mode rather than pretending an email was sent.
- **Account Deletion Implemented (Remediated):**
  - `AuthService.deleteAccount()` deletes the Firebase user (if active), removes the registered credential entry from `duemate_registered_accounts`, clears the active session, and broadcasts `null` on `authStateChanges`.
  - `ProfileScreen` provides **Delete Account** with a confirmation dialog that cancels all OS notifications, clears all Drift SQLite data, and invokes `deleteAccount()`.
- **Session & Sign-Out:**
  - `signOut()` clears `_currentUser` and removes `duemate_auth_user_session` from `SharedPreferences`.
  - `authStateChanges` immediately returns `_Gate` to `LoginScreen`.

## 2. Recommendation for Future Cloud Sync
If you choose to enable Firebase cloud authentication in a future release:
1. Add `android/app/google-services.json` and call `await Firebase.initializeApp()` in `main.dart`.
2. Update `PRIVACY_POLICY_DRAFT.md` and Play Console Data Safety to reflect cloud-stored credentials, and publish an external web account-deletion request URL.
