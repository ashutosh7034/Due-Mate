# DueMate Google Play Data Safety Mapping

This mapping is a working source audit. It does not complete the Google Play Console form and must be confirmed from the final release AAB.

## Baseline

**Current verified release state:** offline-first, local account and local SQLite storage.
**Firebase state:** dependencies may exist, but Firebase is not initialized and no `google-services.json` is present.
**Cloud sync:** not verified.
**Ads:** no advertising SDK verified.
**Analytics/crash reporting:** no active SDK implementation verified.

## Data Safety questions

| Google Play question | Working answer | Status |
|---|---|---|
| Does the app collect or share required data types? | Data is stored locally. No off-device collection or sharing is verified in source. | **NEEDS DEVELOPER CONFIRMATION against final AAB** |
| Personal info: name | Local account name | **Stored locally only** |
| Personal info: email | Local account email | **Stored locally only** |
| Account identifiers or IDs | Generated local user ID | **Stored locally only** |
| Authentication data | Salt and password hash | **Stored locally only** |
| User content: tasks/notes/reminders | Local task and reminder data | **Stored locally only** |
| Photos | Optional local profile-photo path/reference | **Stored locally only** |
| App activity | Notification history and task completion state | **Stored locally only** |
| Backup JSON | User exports to clipboard | **Not automatically transmitted** |
| Analytics | None verified | **NEEDS DEVELOPER CONFIRMATION** |
| Advertising ID | No ad SDK verified | **NEEDS DEVELOPER CONFIRMATION** |
| Crash logs | No crash-reporting SDK verified | **NEEDS DEVELOPER CONFIRMATION** |
| App activity sharing | No verified app sharing | **NEEDS DEVELOPER CONFIRMATION** |
| Data encrypted in transit | No remote transmission verified | **NEEDS DEVELOPER CONFIRMATION** |
| Data encrypted at rest | Password hash is derived with salt/PBKDF2; SQLite encryption is not verified | **NEEDS DEVELOPER CONFIRMATION** |
| Data can be deleted | Local tasks and account deletion implemented | **Verified for local implementation** |
| Account deletion URL required | The app allows account creation and Delete Account is implemented | **Required in Play Console workflow; website URL must be public** |

## Third-party SDK mapping

| SDK/dependency | Verified use | Data Safety implication |
|---|---|---|
| Firebase Core/Auth | Present, but not initialized/configured | Currently not verified to collect or transmit; re-evaluate if configured |
| flutter_local_notifications | Local notifications | No network collection verified |
| image_picker | Optional gallery selection | No upload verified |
| Drift/SQLite | Local database | Local storage |
| SharedPreferences | Local account and settings | Local storage |

## Required Play Console actions

1. Upload the final AAB and inspect merged permissions and SDK package names.
2. Confirm if any Firebase or network SDK is included in the release build.
3. Declare account deletion and provide the public account-deletion URL.
4. Add the public Privacy Policy URL.
5. Complete data collection, sharing, encryption, and retention answers from final source behavior.
6. Do not publish as compliant until the final build and policy answers agree.
