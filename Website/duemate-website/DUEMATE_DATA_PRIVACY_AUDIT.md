# DueMate Data Privacy Audit

Audit date: December 11, 2026
Application: DueMate
Package: `com.deadline.deadline`
Version: `1.0.0`

## Scope

This audit uses the application source, Android manifests, dependencies, and existing local audit documents. It does not assume Firebase or cloud behavior beyond verified source configuration.

## Findings

| Data category | Collected/generated | Storage | Purpose | Shared | Third parties | Deletion | Optional/necessary |
|---|---|---|---|---|---|---|---|
| Tasks, subtasks, notes | Titles, descriptions, notes, deadlines, priorities, status, recurrence fields | Local Drift/SQLite `deadline` database | Core task and reminder management | No verified app sharing | None verified | Individual delete, clear app data, or Delete Account | Necessary for core tasks; optional fields remain optional |
| Categories | Name, icon key, colour, sort order | Local SQLite | Task organization | No verified sharing | None verified | Category delete or account deletion | Optional/organizational |
| Reminders | Timing, kind, notification ID, snooze state | Local SQLite and Android notification service | Deadline delivery | No verified sharing | None verified | Cancel/delete task or account deletion | Necessary for reminder feature |
| In-app notification history | Title, body, category, read state | Local SQLite | Notification centre | No verified sharing | None verified | Account deletion or app data clear | Optional |
| Account name | Full name | SharedPreferences local account/session | Profile display | No verified transmission | None verified | Delete Account or clear app data | Optional profile data |
| Account email | Normalized email | SharedPreferences local account/session | Local account lookup and profile display | No verified transmission | None verified | Delete Account or clear app data | Necessary for local account registration |
| Password verification | 16-byte random salt + PBKDF2-HMAC-SHA256 hash, 10,000 iterations | SharedPreferences | Local sign-in | No verified transmission | None verified | Delete Account or clear app data | Necessary for password account; plain password is not stored in the registered-account record |
| Profile photo | Gallery path or optional photo URL in profile state | Local SharedPreferences path/reference and selected device image | Profile avatar | No verified upload | None verified | Remove photo or Delete Account | Optional |
| App settings | Theme, notification, date, time, focus and reminder preferences | SQLite/AppSettings and SharedPreferences | Personalize app behavior | No verified sharing | None verified | Clear app data or account deletion | Optional |
| Exported backup JSON | Tasks, categories, reminders and related fields | Clipboard, then user-selected storage/app | Manual backup and restore | Only if user shares/saves through another app | Uncontrolled third party selected by user | User deletes external copy | Optional |

## Authentication

- Firebase core and auth dependencies exist and auth code has a conditional Firebase branch.
- `Firebase.initializeApp()` is not called in `lib/main.dart`.
- `google-services.json` is absent.
- Therefore the current source mode is verified as local authentication, with local account and session records in SharedPreferences.
- Password reset is not available as a local email reset. The source returns a manual configuration error in local mode.

## Android permissions

The main manifest requests:

- `POST_NOTIFICATIONS`
- `VIBRATE`
- `RECEIVE_BOOT_COMPLETED`
- `SCHEDULE_EXACT_ALARM`

`USE_EXACT_ALARM` is absent. `allowBackup="false"` is set. Internet and network-state permissions are not declared directly in the release main manifest. Firebase/plugin dependency behavior in the final AAB is NEEDS DEVELOPER CONFIRMATION.

## Backup and restore

- Export is user initiated and copies JSON to the clipboard.
- Restore supports merge or replace. Replace mode deletes current tasks, reminders, categories, and notification rows.
- Android app backup is disabled.
- Profile photo and account credentials are not included in JSON export.

## Account deletion

The in-app Delete Account flow:

1. Cancels all notifications.
2. Clears all SQLite tables.
3. Removes local registered account credentials.
4. Clears the local session.
5. Signs out of Firebase if Firebase is active.

If cloud auth is later configured, Firebase credential deletion and remote deletion behavior require a source and end-to-end confirmation.

## Analytics, advertising, network, cloud

**NOT VERIFIED / NEEDS DEVELOPER CONFIRMATION**

- Analytics SDK behavior
- Crash reporting
- Advertising
- Cloud database
- Remote account storage
- Third-party network requests
- Final AAB merged manifest

No active cloud service is verified in the current source.

## Retention and deletion

Local data remains until deleted through app controls, app data clear, account deletion, or uninstall. Exported backups remain wherever users save or share them. Account-deletion requirements for remote systems cannot be confirmed until cloud services are configured.

## Legal and operational placeholders

- Developer support email: `[DEVELOPER SUPPORT EMAIL REQUIRED]`
- Production Netlify domain: `[DEVELOPER CONFIGURATION REQUIRED]`
- Firebase/cloud configuration status: `[NEEDS DEVELOPER CONFIRMATION]`
- Third-party SDK final AAB audit: `[NEEDS DEVELOPER CONFIRMATION]`
