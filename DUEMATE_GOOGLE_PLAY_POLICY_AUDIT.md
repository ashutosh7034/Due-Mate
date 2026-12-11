# DueMate — Google Play Policy Compliance Audit

**Audit Date:** December 5, 2026  
**Package:** `com.deadline.deadline` | **Version:** `1.0.0+1` | **Target SDK:** `36`

---

## Policy Checklist

| Policy Area | Status | Notes |
|---|---|---|
| **Target API Level (API 36)** | **PASS** | `compileSdk = 36`, `targetSdk = 36` verified in `aapt dump badging`. |
| **64-bit Support & App Bundle** | **PASS** | Signed `.aab` generated (`DueMate-PlayStore-Release.aab`). |
| **Exact Alarm Policy (`USE_EXACT_ALARM`)** | **PASS (Remediated)** | Removed `USE_EXACT_ALARM`; uses `SCHEDULE_EXACT_ALARM` with user opt-in and `inexactAllowWhileIdle` fallback. |
| **Full-Screen Intent Policy** | **PASS** | `USE_FULL_SCREEN_INTENT` is not declared. |
| **Account Deletion Policy** | **PASS (Remediated)** | In-app **Delete Account** flow added in `ProfileScreen` + `AuthService.deleteAccount()`. |
| **Privacy Policy URL** | **MANUAL ACTION** | `release/PRIVACY_POLICY_DRAFT.md` ready; must be hosted at a public HTTPS URL before Play Console submission. |
| **Store Listing Assets** | **MANUAL ACTION** | 1024x500 feature graphic, 512x512 icon, and phone screenshots must be uploaded in Play Console. |
| **Play Console Forms** | **MANUAL ACTION** | Data Safety, Content Rating, Target Audience (13+), Ads (No), and Closed/Internal Testing tracks must be completed in Play Console. |
