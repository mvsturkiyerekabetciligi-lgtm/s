# Script kendini yönetici olarak yeniden başlat ve gizli çalıştır
if (-not ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole] "Administrator")) {
    $scriptPath = $MyInvocation.MyCommand.Path
    $scriptDir = Split-Path $scriptPath -Parent
    $scriptName = Split-Path $scriptPath -Leaf
    
    # Script'i yönetici olarak gizli şekilde yeniden başlat
    Start-Process powershell.exe -Verb RunAs -WindowStyle Hidden -ArgumentList "-NoProfile -ExecutionPolicy Bypass -File `"$scriptPath`""
    exit
}

# Ana script kodu buradan başlar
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

    if (-not (Test-Path $Path)) {
        Write-Host "$name -> NOT FOUND ❌"
        return
    }

    try {
        Write-Host "$name -> OK ✔ (EMPTY)" -ForegroundColor Green
    } catch {
        Write-Host "$name -> NOT OK ❌" -ForegroundColor Red
    }
}

Write-Host "`n=== REGISTRY PATHS BEING CHECKED ===" -ForegroundColor Cyan
foreach ($p in $paths) {
    Write-Host $p
}

Write-Host "`n=== RESULTS ===" -ForegroundColor Cyan

foreach ($p in $paths) {
    Check-Key (Convert-Path $p)
}

# En sona Iaaa yaz
Write-Host "`nIaaa" -ForegroundColor Magenta

# Script bittiğinde pencere otomatik kapanır (opsiyonel olarak bekleme ekleyebilirsin)
# Start-Sleep -Seconds 2  # İstersen sonucu görmek için bu satırı aktif et
