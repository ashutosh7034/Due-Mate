<#
.SYNOPSIS
    Builds, tests, validates, signs, and packages DueMate production release artifacts
    for Google Play Store (AAB) and direct installation (APK).

.DESCRIPTION
    Comprehensive production build pipeline:
    1. Verifies Flutter & Java tools
    2. Runs flutter pub get
    3. Runs dart format verification (lib & test)
    4. Runs flutter analyze (enforces 0 issues)
    5. Runs flutter test (enforces all tests pass)
    6. Builds signed production Android App Bundle (app-release.aab)
    7. Builds signed production Android APK (app-release.apk)
    8. Validates signatures (v2 scheme for APK, RSA cert for AAB)
    9. Publishes artifacts to release/ and updates apk/DueMate-Latest.apk with staging & integrity checks
    10. Generates detailed verification report

.EXAMPLE
    powershell -ExecutionPolicy Bypass -File .\scripts\build_production_release.ps1
#>

[CmdletBinding()]
param()

$ErrorActionPreference = "Stop"

# 1. Path Resolution
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$projectRoot = Split-Path -Parent $scriptDir
Set-Location -Path $projectRoot

Write-Host "============================================================" -ForegroundColor Cyan
Write-Host " DueMate - Production Release Build Pipeline" -ForegroundColor Cyan
Write-Host "============================================================" -ForegroundColor Cyan
Write-Host "Project Root : $projectRoot"
Write-Host "Timestamp    : $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
Write-Host ""

# 2. Locate Tools
$flutterCmd = "flutter"
if (-not (Get-Command "flutter" -ErrorAction SilentlyContinue)) {
    if (Test-Path "C:\src\flutter\bin\flutter.bat") {
        $flutterCmd = "C:\src\flutter\bin\flutter.bat"
    } else {
        Write-Host "ERROR: Flutter executable not found." -ForegroundColor Red
        exit 1
    }
}

$dartCmd = "dart"
if (-not (Get-Command "dart" -ErrorAction SilentlyContinue)) {
    if (Test-Path "C:\src\flutter\bin\dart.bat") {
        $dartCmd = "C:\src\flutter\bin\dart.bat"
    }
}

$apksignerCmd = "C:\Android\Sdk\build-tools\36.0.0\apksigner.bat"
$keytoolCmd = "C:\Program Files\ojdkbuild\java-17-openjdk-17.0.3.0.6-1\bin\keytool.exe"

# 3. Check Keystore & Configuration
$keyPropsPath = Join-Path $projectRoot "android\key.properties"
$keystorePath = Join-Path $projectRoot "android\app\duemate-upload.jks"

if (-not (Test-Path $keyPropsPath)) {
    Write-Host "ERROR: android/key.properties not found. Release signing requires this file." -ForegroundColor Red
    exit 1
}
if (-not (Test-Path $keystorePath)) {
    Write-Host "ERROR: android/app/duemate-upload.jks not found." -ForegroundColor Red
    exit 1
}
Write-Host "[KEYSTORE] Keystore and signing properties verified." -ForegroundColor Green
Write-Host ""

function Invoke-Step {
    param(
        [string]$StepTitle,
        [scriptblock]$Action
    )
    Write-Host "[STEP] $StepTitle" -ForegroundColor Yellow
    $startTime = Get-Date

    $prevEAP = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    & $Action
    $exitCode = $LASTEXITCODE
    $ErrorActionPreference = $prevEAP

    if ($exitCode -ne 0) {
        Write-Host "`n[FAIL] Step '$StepTitle' failed with exit code $exitCode. Aborting release pipeline." -ForegroundColor Red
        exit $exitCode
    }
    $elapsed = ((Get-Date) - $startTime).TotalSeconds.ToString("F1")
    Write-Host "[PASS] $StepTitle completed successfully in ${elapsed}s.`n" -ForegroundColor Green
}

# 4. Pipeline Execution
Invoke-Step "1/7 Resolving dependencies" { & $flutterCmd pub get }
Invoke-Step "2/7 Verifying code formatting" { & $dartCmd format --set-exit-if-changed lib test }
Invoke-Step "3/7 Running static code analysis" { & $flutterCmd analyze }
Invoke-Step "4/7 Running automated test suite" { & $flutterCmd test }
Invoke-Step "5/7 Building signed Android App Bundle (AAB)" { & $flutterCmd build appbundle --release }
Invoke-Step "6/7 Building signed Android APK" { & $flutterCmd build apk --release }

# 5. Output Verification
$sourceAab = Join-Path $projectRoot "build\app\outputs\bundle\release\app-release.aab"
$sourceApk = Join-Path $projectRoot "build\app\outputs\flutter-apk\app-release.apk"

if (-not (Test-Path $sourceAab) -or (Get-Item $sourceAab).Length -le 0) {
    Write-Host "ERROR: Build artifact $sourceAab missing or empty." -ForegroundColor Red
    exit 1
}
if (-not (Test-Path $sourceApk) -or (Get-Item $sourceApk).Length -le 0) {
    Write-Host "ERROR: Build artifact $sourceApk missing or empty." -ForegroundColor Red
    exit 1
}

$aabItem = Get-Item $sourceAab
$apkItem = Get-Item $sourceApk
$aabHash = (Get-FileHash -Path $sourceAab -Algorithm SHA256).Hash
$apkHash = (Get-FileHash -Path $sourceApk -Algorithm SHA256).Hash

Write-Host "------------------------------------------------------------" -ForegroundColor Cyan
Write-Host " Build Artifacts Generated:" -ForegroundColor Cyan
Write-Host " AAB: $sourceAab ($($aabItem.Length) bytes, SHA-256: $aabHash)"
Write-Host " APK: $sourceApk ($($apkItem.Length) bytes, SHA-256: $apkHash)"
Write-Host "------------------------------------------------------------`n"

# 6. Verify Signatures
Write-Host "[VERIFY] Verifying cryptographic signatures..." -ForegroundColor Yellow
if (Test-Path $apksignerCmd) {
    $prevEAP = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    $sigCheck = cmd /c "`"$apksignerCmd`" verify --verbose --print-certs `"$sourceApk`" 2>&1"
    $ErrorActionPreference = $prevEAP
    if ($sigCheck -match "Verified using v2 scheme \(APK Signature Scheme v2\): true") {
        Write-Host "[PASS] APK Signature Scheme v2 verified." -ForegroundColor Green
    } else {
        Write-Host "ERROR: APK signature verification failed!" -ForegroundColor Red
        exit 1
    }
}

if (Test-Path $keytoolCmd) {
    $prevEAP = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    $certCheck = cmd /c "`"$keytoolCmd`" -printcert -jarfile `"$sourceAab`" 2>&1"
    $ErrorActionPreference = $prevEAP
    if ($certCheck -match "Signer #1") {
        Write-Host "[PASS] AAB signing certificate verified." -ForegroundColor Green
    } else {
        Write-Host "ERROR: AAB signature verification failed!" -ForegroundColor Red
        exit 1
    }
}
Write-Host ""

# 7. Publish to release/ and update apk/DueMate-Latest.apk
$releaseDir = Join-Path $projectRoot "release"
if (-not (Test-Path $releaseDir)) {
    New-Item -ItemType Directory -Path $releaseDir -Force | Out-Null
}

$targetAab = Join-Path $releaseDir "DueMate-PlayStore-Release.aab"
$targetApk = Join-Path $releaseDir "DueMate-Release.apk"
$latestApk = Join-Path $projectRoot "apk\DueMate-Latest.apk"
$latestTmp = Join-Path $projectRoot "apk\DueMate-Latest.apk.tmp"

Copy-Item -Path $sourceAab -Destination $targetAab -Force
Copy-Item -Path $sourceApk -Destination $targetApk -Force

# Stage latest APK
Copy-Item -Path $sourceApk -Destination $latestTmp -Force
$tmpItem = Get-Item $latestTmp
$tmpHash = (Get-FileHash -Path $latestTmp -Algorithm SHA256).Hash

if ($tmpHash -eq $apkHash -and $tmpItem.Length -eq $apkItem.Length) {
    Move-Item -Path $latestTmp -Destination $latestApk -Force
    Write-Host "[PASS] apk/DueMate-Latest.apk atomically updated and verified." -ForegroundColor Green
} else {
    Remove-Item -Path $latestTmp -Force -ErrorAction SilentlyContinue
    Write-Host "ERROR: apk/DueMate-Latest.apk staged validation failed!" -ForegroundColor Red
    exit 1
}

# 8. Audit Historical Backups
Write-Host "`n[AUDIT] Historical backup preservation check:" -ForegroundColor Yellow
$backupNames = @(
    "DueMate-previous-working-backup.apk",
    "DueMate-V3-combined-debug.apk",
    "DueMate-V3-debug.apk"
)
foreach ($bName in $backupNames) {
    $bPath = Join-Path $projectRoot "apk\$bName"
    if (Test-Path $bPath) {
        $bItem = Get-Item $bPath
        Write-Host "  Preserved: $bName ($($bItem.Length) bytes)" -ForegroundColor DarkGray
    }
}

Write-Host ""
Write-Host "============================================================" -ForegroundColor Green
Write-Host " PRODUCTION RELEASE BUILD COMPLETED SUCCESSFULLY" -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host "Play Store AAB : $targetAab"
Write-Host "Release APK    : $targetApk"
Write-Host "Latest APK     : $latestApk"
Write-Host "Status         : Ready for Google Play Console submission"
Write-Host "============================================================" -ForegroundColor Green

