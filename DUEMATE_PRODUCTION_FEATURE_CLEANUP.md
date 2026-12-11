# DueMate — Production Feature & Debug Cleanup Report

**Audit Date:** December 5, 2026

---

## Debug & Testing Surface Removed or Locked Down

| Item Found | Location | Action Taken | Verification in Release |
|---|---|---|---|
| **Notification Diagnostics tile in Profile** | `lib/features/profile/profile_screen.dart` | Gated behind `if (kDebugMode)` | Unreachable in release builds |
| **Notification Diagnostics tile in Settings** | `lib/features/profile/notification_settings_screen.dart` | Gated behind `if (kDebugMode)` | Unreachable in release builds |
| **Hidden 7-tap gesture in About** | `lib/features/profile/about_screen.dart` | **Completely removed** `_VersionLabel` gesture; restored plain `Text` | Removed from source |
| **Diagnostics route in `AppRoutes`** | `lib/routes/app_routes.dart` | **Removed** `notificationDiagnostics` constant | Removed from route table |
| **`NotificationDiagnosticsScreen.open()`** | `lib/features/profile/notification_diagnostics_screen.dart` | Added `if (!kDebugMode) return Future.value();` guard | Unreachable in release builds |
| **`NotificationService.sendTestNotification()`** | `lib/core/notifications/notification_service.dart` | Added `if (!kDebugMode || !_supported) return false;` guard | Disabled in release builds |
| **Sample Data & Reset Data buttons** | `lib/features/profile/about_screen.dart` | Verified gated behind `if (kDebugMode)` | Tree-shaken in release builds |
| **Fake Forgot Password flow** | `lib/features/auth/login_screen.dart`, `auth_service.dart` | Hidden when `!isCloudAuthEnabled`; `sendPasswordReset` returns explicit failure in offline mode | Removed from offline login UI |
| **Unguarded `debugPrint` logging** | `lib/providers/task_controller.dart` | Wrapped with `if (kDebugMode)` | No task IDs or stack traces logged in release |
| **Automated Test Suite (`test/`)** | `test/` directory | Preserved intact (231 tests passing) | Not bundled into release APK/AAB |
