# Privacy Policy for DueMate

**Effective Date:** November 6, 2026  
**Application Name:** DueMate  
**Package Name:** `com.deadline.deadline`  
**Developer:** DueMate Team

---

## 1. Overview
DueMate is an offline-first task management and deadline reminder application designed to help users track personal, educational, and professional commitments. We respect your privacy: DueMate is architected to operate primarily on-device without selling, renting, or broadcasting your personal task data to third parties.

---

## 2. Information We Collect and Process

### A. Information Stored Locally on Your Device
- **Tasks & Commitments:** Titles, descriptions, deadlines, subtasks, notes, priority levels, categories, completion timestamps, and recurring interval schedules.
- **Preferences:** Notification preferences, alarm sound selections, vibration settings, snooze intervals, and theme choices.
- **Local Storage Mechanism:** All tasks and settings are persisted locally in an on-device SQLite database utilizing the Drift persistence engine.

### B. Optional Account & Profile Data
- If you opt to sign in (e.g., via Firebase Authentication), we process your authentication credentials (email address, user UID) to maintain your login session.
- Profile pictures selected via the local photo picker remain stored locally on your device storage unless explicit cloud sync is activated.

---

## 3. Permissions Used and Why

DueMate requests only the permissions strictly required to perform its core task scheduling and reminder operations:

| Permission | Technical Name | Reason & Purpose |
|---|---|---|
| **Post Notifications** | `android.permission.POST_NOTIFICATIONS` | Required on Android 13+ (API 33+) to display deadline reminders, alarms, and snooze alerts. |
| **Vibrate** | `android.permission.VIBRATE` | Required to provide haptic feedback and vibration patterns for urgent task alarms. |
| **Run at Startup / Boot Recovery** | `android.permission.RECEIVE_BOOT_COMPLETED` | Required so that pending task deadlines and recurring alarms are automatically rescheduled if your phone restarts. |
| **Exact Alarms** | `android.permission.USE_EXACT_ALARM`<br>`android.permission.SCHEDULE_EXACT_ALARM` | Core functionality: Required for time-sensitive reminder alarms to ring at the exact scheduled deadline minute even in Android Doze mode. |
| **Internet Access** | `android.permission.INTERNET`<br>`android.permission.ACCESS_NETWORK_STATE` | Used only if you choose to authenticate with cloud services or sync account information. Core task management works 100% offline. |

---

## 4. Third-Party Services
DueMate integrates standard mobile libraries to support authentication and notifications:
- **Firebase Authentication (Google LLC):** Manages user sign-in and password resets (Privacy Policy: [Google Privacy Policy](https://policies.google.com/privacy)).
- **Google Play Services:** Delivers required framework and runtime services on Android devices.

---

## 5. Data Retention and Deletion
- **On-Device Data:** You retain full ownership and control of your tasks. Deleting a task, category, or clearing application storage permanently deletes the records from your device SQLite database.
- **Account Deletion:** Users may delete their profile session directly within the application Settings or request data purge at any time.

---

## 6. Children's Privacy
DueMate is a general-audience productivity tool and is not directed at children under the age of 13. We do not knowingly collect personal information from children.

---

## 7. Security
DueMate uses standard security controls, including Android sandboxed application storage and TLS encryption for all authentication network traffic. Plaintext passwords are never stored in the database.

---

## 8. Contact Us
If you have any questions or feedback regarding this Privacy Policy, please contact:
- **Email:** ashutosh3276s16@gmail.com
- **Repository:** https://github.com/ashutosh7034/Due-Mate

