# DueMate — Final Release Artifact Inventory

**Generated:** December 5, 2026  
**Application:** DueMate (`com.deadline.deadline`)  
**Version:** `1.0.0+1` | **Target SDK:** `36` (Android 16)

---

## 1. Active Synchronized Release Artifacts

| Artifact | Path | Size (Bytes) | SHA-256 Checksum | Sync Status |
|---|---|---|---|---|
| **Active Latest APK** | `apk/DueMate-Latest.apk` | `72,177,722` | `D693654470B56017FD0B15986A2E52955FE243C3CB24C71288CBF22EF57E6916` | **Bit-identical with `release/DueMate-Release.apk`** |
| **Production Release APK** | `release/DueMate-Release.apk` | `72,177,722` | `D693654470B56017FD0B15986A2E52955FE243C3CB24C71288CBF22EF57E6916` | **Verified** |
| **Google Play App Bundle** | `release/DueMate-PlayStore-Release.aab` | `68,471,278` | `0EE42FB719C7C376F5A9064930019452DFDAB76A7C41C8ACFBEF8607448E6F88` | **Verified** |

---

## 2. Signature Verification

All three active artifacts are signed with the same upload keystore (`android/app/duemate-upload.jks`, alias `duemate_upload`, RSA 2048-bit):

- **`apk/DueMate-Latest.apk`** (`apksigner verify --verbose --print-certs`):
  - `Verifies`
  - `Verified using v2 scheme (APK Signature Scheme v2): true`
  - `Signer #1 certificate SHA-256 digest: a5bee236ddb11a871acb40cd01af4b247a4fab178abb758d50345550f1d57b2b`
- **`release/DueMate-Release.apk`** (`apksigner verify --verbose --print-certs`):
  - `Verifies`
  - `Verified using v2 scheme (APK Signature Scheme v2): true`
  - `Signer #1 certificate SHA-256 digest: a5bee236ddb11a871acb40cd01af4b247a4fab178abb758d50345550f1d57b2b`
- **`release/DueMate-PlayStore-Release.aab`** (`keytool -printcert -jarfile`):
  - `Signer #1`
  - `SHA256: A5:BE:E2:36:DD:B1:1A:87:1A:CB:40:CD:01:AF:4B:24:7A:4F:AB:17:8A:BB:75:8D:50:34:55:50:F1:D5:7B:2B`

---

## 3. Archived Historical APKs

Moved out of `apk/` into `archive/historical-apks/` (preserved intact, not deleted):

| Archived File | Archive Path | Size (Bytes) | SHA-256 Checksum |
|---|---|---|---|
| `DueMate-previous-working-backup.apk` | `archive/historical-apks/DueMate-previous-working-backup.apk` | `195,494,866` | `908E51B6BB15184931B2F642B682343C891B280CE17A968A08D55A098EE14E8F` |
| `DueMate-V3-combined-debug.apk` | `archive/historical-apks/DueMate-V3-combined-debug.apk` | `172,384,347` | `79F8BDF8835C070E49290867E9168794CCAE9578C73E5EDF596B3F1AF8CC42F9` |
| `DueMate-V3-debug.apk` | `archive/historical-apks/DueMate-V3-debug.apk` | `172,384,347` | `74E5C267D1098294EA7391CD66494279F6547DC272053F5B6875E265D0032B07` |

---

## 4. Final Folder Listings

### `apk/`
- `apk/DueMate-Latest.apk` (`72,177,722 bytes`)
- `apk/README.md` (`3,732 bytes`)

### `release/`
- `release/DueMate-PlayStore-Release.aab` (`68,471,278 bytes`)
- `release/DueMate-Release.apk` (`72,177,722 bytes`)
- `release/PLAY_STORE_READINESS_REPORT.md` (`3,698 bytes`)
- `release/PRIVACY_POLICY_DRAFT.md` (`3,980 bytes`)
- `release/README.md` (`1,944 bytes`)
- `release/RELEASE_BUILD_REPORT.md` (`4,053 bytes`)
- `release/RELEASE_CHECKLIST.md` (`4,173 bytes`)

### `archive/historical-apks/`
- `archive/historical-apks/DueMate-previous-working-backup.apk` (`195,494,866 bytes`)
- `archive/historical-apks/DueMate-V3-combined-debug.apk` (`172,384,347 bytes`)
- `archive/historical-apks/DueMate-V3-debug.apk` (`172,384,347 bytes`)
