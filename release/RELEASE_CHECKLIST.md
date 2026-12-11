# Play Store Submission & QA Release Checklist — DueMate

Use this checklist to track the final steps for Google Play Console submission and device QA.

---

## 1. Technical Deliverables (Completed)
- [x] Android `compileSdk = 36` and `targetSdk = 36` configured in `android/app/build.gradle.kts`.
- [x] Application ID verified as `com.deadline.deadline`.
- [x] Production application label verified as `DueMate`.
- [x] Release upload keystore generated and configured (`duemate-upload.jks`).
- [x] Keystore and `key.properties` added to `.gitignore`.
- [x] ProGuard/R8 protection rules configured in `android/app/proguard-rules.pro`.
- [x] Dart format check passed (`dart format --set-exit-if-changed lib test`).
- [x] Static analysis passed (`flutter analyze` - 0 issues).
- [x] Automated test suite passed (227/227 tests passing).
- [x] Signed production Android App Bundle generated: `release/DueMate-PlayStore-Release.aab`.
- [x] Signed production release APK generated: `release/DueMate-Release.apk`.
- [x] `apk/DueMate-Latest.apk` updated and verified.
- [x] Historical backup APKs audited and preserved.

---

## 2. Keystore Backup & Security Instructions
> [!CRITICAL]
> **BACK UP YOUR KEYSTORE IMMEDIATELY**:
> The upload keystore is located at `android/app/duemate-upload.jks` with credentials in `android/key.properties`.
> If you lose this keystore, you will be unable to upload updates to Google Play without requesting a key reset from Google Play Developer Support.
> 
> **Recommended Backup Steps:**
> 1. Copy `android/app/duemate-upload.jks` and `android/key.properties` to an encrypted, offline backup (e.g., password manager vault, secure USB drive).
> 2. Never commit either file to Git or public repositories.

---

## 3. Real Device QA Checklist (Prior to Public Release)
Install `release/DueMate-Release.apk` directly on a physical Android device (`adb install release/DueMate-Release.apk`) and perform the following test cases:

- [ ] **App Launch:** Fresh launch displays launcher icon and opens dashboard smoothly.
- [ ] **Notification Permission:** Android 13+ prompts for POST_NOTIFICATIONS on first launch or reminder schedule.
- [ ] **Exact Alarm Permission:** Under device settings > Apps > DueMate > Alarms & reminders, verify exact alarm is permitted.
- [ ] **Quick Add & Custom Deadline:** Add task via Quick Add, tap deadline chip, set time to 2 minutes from now.
- [ ] **Alarm Delivery in Doze Mode:** Lock screen and let phone sleep; verify alarm fires at exact minute with sound/vibration.
- [ ] **Action Buttons:** Tap **Complete** from notification banner; verify task completes without opening app.
- [ ] **Snooze Action:** Tap **Snooze**; verify reminder reschedules for configured snooze duration.
- [ ] **Reboot Recovery:** Schedule a reminder 15 minutes ahead, reboot the phone, verify reminder fires on schedule post-boot.
- [ ] **Category Management:** Create, edit, and safely delete a category with reassignment.
- [ ] **Profile Photo:** Select avatar image from gallery; verify persistent render.

---

## 4. Google Play Console Submission Steps
1. Log in to [Google Play Console](https://play.google.com/console).
2. Select or create app:
   - **App name:** DueMate
   - **Default language:** English (United States)
   - **App or Game:** App
   - **Free or Paid:** Free
3. **App Signing:**
   - Under **Release > Setup > App signing**, opt in to **Play App Signing**.
4. **Upload Bundle:**
   - Go to **Testing > Internal testing** (or **Closed testing**).
   - Create new release and upload [`release/DueMate-PlayStore-Release.aab`](file:///C:/Users/Ashutosh%20Pandey/Downloads/Remainder%20application/release/DueMate-PlayStore-Release.aab).
   - Add release notes (e.g., *"Initial production release candidate for DueMate task manager"*).
5. **Store Presence:**
   - Complete Main store listing (App icon 512x512, Feature graphic 1024x500, Screenshots).
   - Provide Privacy Policy URL (point to hosted copy of `release/PRIVACY_POLICY_DRAFT.md`).
6. **Policy Declarations:**
   - Complete Data safety, Content rating, Target audience, Ads declaration, and `USE_EXACT_ALARM` justification.
7. **Submit for Review.**

