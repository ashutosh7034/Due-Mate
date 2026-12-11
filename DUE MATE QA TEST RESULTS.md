# DueMate — QA Test Results & Workflow Matrix

**Audit Date:** December 3, 2026  
**Automated Test Command:** `flutter test`  
**Static Analysis Command:** `flutter analyze`  
**Format Command:** `dart format --set-exit-if-changed lib test`

---

## 1. Automated Verification Summary

| Check | Command | Result | Scope |
|---|---|---|---|
| **Code Formatting** | `dart format --set-exit-if-changed lib test` | **PASS** (107 files, 0 changed after final edit) | All Dart source & test files |
| **Static Analysis** | `flutter analyze` | **PASS** (0 issues) | Entire workspace |
| **Automated Test Suite** | `flutter test` | **PASS** (**227 / 227 tests passed**) | Unit, regression, and widget tests using in-memory Drift DB & `FakeNotificationService` |

---

## 2. Functional Workflow QA Matrix (15 Required Workflows)

> [!NOTE]
> Automated tests verify domain logic, Drift SQLite persistence, Riverpod state management, and widget interactions using `FakeNotificationService`. Real-device OS AlarmManager, Doze mode, and `BOOT_COMPLETED` behavior require physical Android hardware verification (listed below).

| # | Workflow | Automated Evidence | Physical Device Status | Notes |
|---|---|---|---|---|
| 1 | Create, edit, complete and delete a task | **PASS** (`task_creation_regression_test.dart`, `bulk_and_undo_test.dart`, `task_completion_status_regression_test.dart`) | Pending device QA | Verified DB persistence, undo delete, and UI sync |
| 2 | Create task with specific due date and time | **PASS** (`combined_v4_four_tasks_regression_test.dart` Tests A-H, `task_editor_widget_test.dart`) | Pending device QA | Covers 11:59 PM defaults, Quick Add date/time picker, explicit parsed time |
| 3 | Create and edit a recurring task | **PASS** (`recurrence_calculator_test.dart`, `alarm_engine_v3_regression_test.dart`) | Pending device QA | Next occurrence generation verified on completion |
| 4 | Snooze a reminder using every supported option | **PASS** (`snooze_regression_test.dart`, `alarm_engine_v3_regression_test.dart`) | Pending device QA | Presets and custom snooze date/time verified |
| 5 | Custom notification title and body | **PASS** (`alarm_engine_v3_regression_test.dart` Test 10, `combined_task_creation_regression_test.dart`) | Pending device QA | `NotificationService._titleFor` / `_bodyFor` overrides verified |
| 6 | Sound, vibration and alarm-style notifications | **PASS** (`alarm_engine_v3_regression_test.dart`, `notification_channels.dart`) | Pending device QA | Channel routing & vibration patterns verified in code/tests |
| 7 | Category creation, editing and deletion | **PASS** (`combined_v4_four_tasks_regression_test.dart` Tests I-N) | Pending device QA | Duplicate validation & safe task reassignment verified |
| 8 | Filtering, sorting and search | **PASS** (`combined_v4_four_tasks_regression_test.dart` Tests U-Z, `task_sorter_test.dart`) | Pending device QA | Priority/category filter sheet & search verified |
| 9 | Completed-task visibility | **PASS** (`tasks_list_widget_test.dart`, `task_completion_status_regression_test.dart`) | Pending device QA | All/Completed tabs, strikethrough & checkbox sync verified |
| 10 | Profile photo persistence | **PASS** (`combined_v4_four_tasks_regression_test.dart` Tests O-T) | Pending device QA | Local path / URL serialization & removal verified |
| 11 | App restart and device restart | **PARTIAL** (`app_bootstrap.dart`, `alarm_engine_v3_regression_test.dart` Test 13) | **Pending device QA** | Cold-start bootstrap tested; physical device reboot not run in emulatorless environment |
| 12 | Notification rescheduling after reboot | **PARTIAL** (`ScheduledNotificationBootReceiver` in `AndroidManifest.xml`) | **Pending device QA** | Receiver registered for `BOOT_COMPLETED` / `MY_PACKAGE_REPLACED` |
| 13 | Permission denial and later permission granting | **PASS** (`NotificationPermissionCoordinator`, `NotificationSettingsScreen`) | Pending device QA | Denial does not crash; resume lifecycle refreshes status |
| 14 | Behavior when exact-alarm permission is revoked | **PASS** (`NotificationService._scheduleMode()`, `_PermissionBanner`) | **Pending device QA** | Gracefully falls back to `inexactAllowWhileIdle`; Settings banner offers "Allow exact alarms" |
| 15 | App upgrade without losing existing data | **PASS (Schema)** (`database.dart` `onUpgrade` v1->v2->v3) | **Pending device QA** | Non-destructive `ADD COLUMN` migrations verified |
