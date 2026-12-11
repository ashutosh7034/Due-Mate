# DueMate — Complete Feature & Component Inventory

**Audit Date:** December 3, 2026  
**Application:** DueMate (`com.deadline.deadline`, v1.0.0+1)

---

## 1. Screens, Bottom Sheets & Navigation Destinations

| Feature / Component | File Location | Implementation Status | Test Coverage | Production Suitability | Recommended Action |
|---|---|---|---|---|---|
| **App Gate & Bootstrap** | `lib/app.dart`, `lib/core/services/app_bootstrap.dart` | Complete (Splash -> Auth Gate -> Onboarding -> AppShell) | Covered by widget & unit tests | **Suitable** (Note: auth gate enforces local login) | Clarify/resolve local auth blocker before launch |
| **Main 5-Tab Shell** | `lib/features/shell/app_shell.dart`, `lib/features/shell/widgets/shell_fab.dart` | Complete (`IndexedStack` with Home, Tasks, Calendar, Alerts, Profile) | `test/widget/dashboard_widget_test.dart` | **Suitable** | None |
| **Dashboard (Home)** | `lib/features/dashboard/dashboard_screen.dart`, `daily_summary_card.dart` | Complete (Overdue, Due Today, Upcoming, Daily Summary, Pull-to-refresh) | `test/widget/dashboard_widget_test.dart` | **Suitable** | None |
| **Tasks List & Filters** | `lib/features/tasks/tasks_screen.dart` | Complete (Search, View tabs, Bulk complete/delete, Redesigned Filter Sheet) | `test/widget/tasks_list_widget_test.dart`, `combined_v4_four_tasks_regression_test.dart` | **Suitable** | None |
| **Quick Add Sheet** | `lib/features/tasks/quick_add_sheet.dart`, `lib/core/utils/quick_add_parser.dart` | Complete (NLP parsing, Today/Tomorrow/1 week/No deadline shortcuts, 11:59 PM default, tap-to-edit date/time) | `quick_add_parser_test.dart`, `combined_task_creation_regression_test.dart`, `combined_v4_four_tasks_regression_test.dart` | **Suitable** | None |
| **Full Task Editor** | `lib/features/tasks/task_editor_sheet.dart`, `reminder_selector.dart` | Complete (Title, description, notes, priority, category, deadline, reminders, alarm type, sound/vibration, custom notification text, recurrence, subtasks) | `test/widget/task_editor_widget_test.dart`, `task_creation_regression_test.dart` | **Suitable** | None |
| **Task Details** | `lib/features/tasks/task_details_screen.dart` | Complete (Status, priority, snooze banner, subtasks, reminders, complete/reopen/reschedule/focus/delete) | Covered via integration & task completion tests | **Suitable** | None |
| **Snooze & Reschedule Sheets** | `lib/features/tasks/snooze_sheet.dart`, `reschedule_sheet.dart` | Complete (Preset snooze + custom date/time snooze + quick reschedule) | `snooze_regression_test.dart`, `alarm_engine_v3_regression_test.dart` | **Suitable** | None |
| **Alarm-Style Alert Screen** | `lib/features/tasks/widgets/alarm_screen.dart` | Complete (In-app full-screen dialog on notification tap with Complete, Snooze, Open Task, Dismiss) | Covered in `alarm_engine_v3_regression_test.dart` | **Suitable** (Note: in-app only; no lock-screen `USE_FULL_SCREEN_INTENT`) | Document behavior clearly to users |
| **Calendar View** | `lib/features/calendar/calendar_screen.dart` | Complete (`TableCalendar` month/2-week/week, severity dot markers, per-day list) | Covered via app shell & unit date utilities | **Suitable** | None |
| **Alerts / Notification Centre** | `lib/features/notifications/notifications_screen.dart` | Complete (Upcoming OS reminders vs Delivered history, 8 filter chips, Mark all read) | `alerts_filter_regression_test.dart` | **Suitable** | None |
| **Focus Mode** | `lib/features/focus/focus_mode_screen.dart` | Complete (25-minute focus timer with ring, pause/reset, mark complete) | Basic widget structure | **Suitable** | None |
| **Categories CRUD** | `lib/features/profile/categories_screen.dart` | Complete (Create, Edit name/icon/color, duplicate validation, safe Delete with task reassignment, default protection) | `combined_v4_four_tasks_regression_test.dart` (Tests I-N) | **Suitable** | None |
| **Profile & Photo Management** | `lib/features/profile/profile_screen.dart` | Complete (Stats, Preferences, Name edit, Gallery photo picker, Remove photo, Sign Out) | `combined_v4_four_tasks_regression_test.dart` (Tests O-T) | **Needs Work (Blocker)** | Add **Delete Account** option; remove redundant `Account Profile` tile (Low/Medium) |
| **Notification Settings** | `lib/features/profile/notification_settings_screen.dart` | Complete (Permission banner incl. exact alarm status, master switch, defaults, busy hours) | Verified via widget/unit settings tests | **Suitable (Fixed)** | Diagnostics link hidden from normal users in release mode |
| **Notification Diagnostics** | `lib/features/profile/notification_diagnostics_screen.dart` | Complete (OS permission status, test notification button, channel list, pending alarm count) | Manual / QA tool | **Developer-Only (Fixed)** | Gated behind `kDebugMode` & 7-tap version gesture on About screen |
| **Appearance Settings** | `lib/features/profile/appearance_screen.dart` | Complete (Theme mode, week start, date format, 12h/24h time format) | `settings_repository_test.dart` | **Suitable** | None |
| **Data & Backup** | `lib/features/profile/data_management_screen.dart`, `backup_service.dart` | Complete (JSON export to clipboard, validation preview, merge/replace restore) | `backup_service_test.dart` | **Suitable** | None |
| **About & Dev Utilities** | `lib/features/profile/about_screen.dart` | Complete (App info, privacy summary, `kDebugMode`-only sample data/reset, 7-tap dev diagnostics trigger) | Manual | **Suitable (Fixed)** | Add clickable Privacy Policy URL once hosted |
| **Login & Register** | `lib/features/auth/login_screen.dart`, `register_screen.dart` | Complete UI, but backed by plaintext local fallback in production | `auth_service_test.dart` | **BLOCKER** | Fix plaintext password storage & fake Forgot Password reset |
| **Onboarding** | `lib/features/onboarding/onboarding_screen.dart` | Complete (3-page intro + notification permission request on final step) | Manual | **Suitable** | None |

---

## 2. Core Services, Providers & Database Tables

| Component | File Location | Implementation Status | Test Coverage | Production Suitability |
|---|---|---|---|---|
| **SQLite / Drift Database** | `lib/core/database/database.dart`, `tables.dart` | Schema v3 (`Categories`, `Tasks`, `Reminders`, `TaskNotifications`, `AppSettings`), safe `onUpgrade` migrations (v1->v2->v3), foreign keys ON, 9 indexes | `task_repository_test.dart`, `reminder_repository_test.dart`, `notification_repository_test.dart`, `settings_repository_test.dart` | **Suitable** |
| **Notification Service** | `lib/core/notifications/notification_service.dart`, `notification_channels.dart` | 6 Android channels, `zonedSchedule` with `exactAllowWhileIdle` / `inexactAllowWhileIdle` fallback, timezone resolution (`Asia/Calcutta` fallback), cold-start launch payload | `notification_flow_test.dart`, `notification_scheduling_regression_test.dart` | **Suitable** (Subject to `USE_EXACT_ALARM` Play review) |
| **Reminder Service & Planner** | `lib/core/notifications/reminder_service.dart`, `reminder_planner.dart` | Exact scheduling, snooze, repeat-until-completed bounded repeats, daily summary, completion/deletion cancellation | `reminder_service_test.dart`, `reminder_planner_test.dart`, `alarm_engine_v3_regression_test.dart` | **Suitable** |
| **Permission Coordinator** | `lib/core/notifications/notification_permission_coordinator.dart` | First-launch opt-in dialog, persistent denial tracking, Android Settings deep-link | Unit/widget covered | **Suitable** |
| **Auth Service** | `lib/core/auth/auth_service.dart`, `auth_user.dart` | Dual Firebase/Local auth; Firebase inactive (`google-services.json` absent), local stores plaintext passwords | `auth_service_test.dart` | **BLOCKER** |
| **Task Controller & Providers** | `lib/providers/task_controller.dart`, `task_providers.dart`, `settings_provider.dart`, `auth_provider.dart` | Riverpod state management, atomic rollback on task insert failure, recurrence generation | `bulk_and_undo_test.dart`, `task_completion_status_regression_test.dart` | **Suitable (Fixed)** |
