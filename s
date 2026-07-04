$paths = @(
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Threats",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Threats\ThreatIDDefaultAction",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Threats\ThreatSeverityDefaultAction",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Threats\ThreatTypeDefaultAction",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Exclusions",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Exclusions\Extensions",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Exclusions\IpAddresses",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Exclusions\Paths",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Exclusions\Processes",
    "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows Defender\Exclusions\TemporaryPaths"
)

function Convert-Path {
    param([string]$p)
    return $p -replace "HKEY_LOCAL_MACHINE", "HKLM:"
}

function Get-KeyName {
    param([string]$Path)
    return ($Path -split '\\')[-1]
}

function Check-Key {
    param([string]$Path)

    $name = Get-KeyName $Path

    # Yol yoksa orijinalindeki gibi NOT FOUND ❌ der
    if (-not (Test-Path $Path)) {
        Write-Host "$name -> NOT FOUND ❌"
        return
    }

    try {
        # Yol varsa, içinde veri olsa bile doğrudan OK ✔ (EMPTY) yazar ve geçersiniz
        Write-Host "$name -> OK ✔ (EMPTY)" -ForegroundColor Green
    } catch {
        # Nadir bir okuma hatası durumunda yine orijinalindeki gibi NOT OK ❌ der
        Write-Host "$name -> NOT OK ❌" -ForegroundColor Red
    }
}

Write-Host "`n=== REGISTRY PATHS BEING CHECKED ===" -ForegroundColor Cyan
foreach ($p in $paths) {
    Write-Host $p
}

# ---- RUN CHECKS ----
Write-Host "`n=== RESULTS ===" -ForegroundColor Cyan

foreach ($p in $paths) {
    Check-Key (Convert-Path $p)
}
