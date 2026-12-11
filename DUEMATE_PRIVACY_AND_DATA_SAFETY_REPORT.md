# DueMate — Privacy & Google Play Data Safety Report

**Audit Date:** December 5, 2026  
**Draft Policy:** `release/PRIVACY_POLICY_DRAFT.md`

---

## 1. Evidence-Based Data Inventory

| Data Type | Collected / Stored? | Leaves Device? | Shared with 3rd Parties? | Storage & Encryption | Deletion Behavior |
|---|---|---|---|---|---|
| **Tasks, Subtasks, Notes, Categories, Reminders** | **Yes** (on-device) | **No** (unless user manually exports JSON via clipboard) | **No** | Local SQLite (`deadline` DB via Drift); `allowBackup="false"` | Deleted via task/category delete, **Delete Account**, or app uninstall |
| **Account Name & Email** | **Yes** (on-device) | **No** (Firebase inactive; local `SharedPreferences` only) | **No** | Local `SharedPreferences` | Deleted via **Delete Account** in `ProfileScreen` |
| **Account Password** | **Yes** (salted hash only) | **No** | **No** | 16-byte random salt + 10,000-iter PBKDF2-HMAC-SHA256 | Deleted via **Delete Account** |
| **Profile Photo** | **Optional** (on-device path) | **No** | **No** | Local file path via `image_picker` | Removable via "Remove photo" or **Delete Account** |
| **Analytics / Crashlytics / Ads** | **No** | **No** | **No** | N/A | N/A |

---

## 2. Google Play Data Safety Declaration Guide
- **Does your app collect or share any of the required user data types?**
  - **Yes** (Account info: Name, Email; User content: Tasks; Photos: optional local profile photo — stored on-device).
  - *Note:* Google Play defines "collected" as transmitted off-device. Because DueMate v1.0.0 is currently 100% offline (no `google-services.json`, no analytics, no crashlytics), you may declare **No data collected off-device** if Firebase remains unconfigured, **OR** if you enable Firebase later, declare Email/Name/User ID as collected and encrypted in transit.
- **Data Shared:** **No**.
- **Ads Declaration:** **No**, app does not contain ads.
- **Account Deletion:** In-app **Delete Account** is implemented and verified (`ProfileScreen` -> `Delete Account`).
- **Privacy Policy URL (Action Required):** Host `release/PRIVACY_POLICY_DRAFT.md` at a public HTTPS URL and enter it in Play Console (and optionally link it in `AboutScreen`).
