# DueMate — Final Release Certification

**Certification Date:** December 5, 2026  
**Application:** DueMate (`com.deadline.deadline`)  
**Version:** `1.0.0+1` | **Target SDK:** `36` (Android 16) | **Min SDK:** `24` (Android 7.0)

---

## Final Certification Status

> **STATUS: D. READY FOR INTERNAL TESTING**
> *(All Critical and High code-level security vulnerabilities, plaintext password storage, fake password reset, account deletion, `USE_EXACT_ALARM` manifest compliance, and debug/diagnostics cleanup have been remediated and verified in the signed release artifacts. Status is **D (Ready for Internal Testing)** rather than **E** solely because physical Android 13/14+ device QA, Play Console policy/Data Safety declarations, and public Privacy Policy URL hosting require manual execution outside this workspace.)*

---

## Verified Signed Release Artifacts

| Artifact | Path | Size (Bytes) | SHA-256 Checksum | Signature Status |
|---|---|---|---|---|
| **Play Store App Bundle** | `release/DueMate-PlayStore-Release.aab` | `68,471,278` (~65.3 MB) | `0EE42FB719C7C376F5A9064930019452DFDAB76A7C41C8ACFBEF8607448E6F88` | **Verified** (`keytool -printcert`) |
| **Release APK** | `release/DueMate-Release.apk` | `72,177,722` (~68.8 MB) | `D693654470B56017FD0B15986A2E52955FE243C3CB24C71288CBF22EF57E6916` | **Verified** (`apksigner` v2) |
| **Latest Active APK** | `apk/DueMate-Latest.apk` | `72,177,722` (~68.8 MB) | `D693654470B56017FD0B15986A2E52955FE243C3CB24C71288CBF22EF57E6916` | **Verified** (atomic copy) |

### Historical Backups Preserved
- `apk/DueMate-previous-working-backup.apk` (`195,494,866 bytes`) — untouched
- `apk/DueMate-V3-combined-debug.apk` (`172,384,347 bytes`) — untouched
- `apk/DueMate-V3-debug.apk` (`172,384,347 bytes`) — untouched

---

## Remaining Manual Steps Required from Owner
1. **Physical Device QA:** Install `release/DueMate-Release.apk` on a physical Android 13/14+ device and verify live alarm delivery, Doze mode, reboot recovery (`BOOT_COMPLETED`), exact-alarm permission toggle, and account deletion.
2. **Host Privacy Policy:** Publish `release/PRIVACY_POLICY_DRAFT.md` at a public HTTPS URL.
3. **Play Console Setup:** Upload `release/DueMate-PlayStore-Release.aab` to Internal Testing, enroll in Play App Signing, upload store graphics (feature graphic & screenshots), and complete Data Safety, Content Rating, Target Audience, and Ads declarations.
4. **Backup Keystore:** Keep an offline encrypted backup of `android/app/duemate-upload.jks` and `android/key.properties`.
