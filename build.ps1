# SantientPHP Game Engine - Build & Automation Script
[CmdletBinding()]
param (
    [switch]$Run,
    [switch]$CheckOnly,
    [switch]$Clean,
    [switch]$Release,
    [switch]$DebugMode,
    [switch]$Test,
    [string]$Target = "games/bigfoot/main.sph",
    [string]$OptLevel = "-O0"
)

$ErrorActionPreference = "Stop"

$sphcCandidates = @(
    "C:\Users\waula\OneDrive\Desktop\santientphp\build\bin\sphc.exe",
    "C:\Program Files\SantientPHP\bin\sphc.exe",
    (Get-Command sphc -ErrorAction SilentlyContinue | Select-Object -ExpandProperty Source -ErrorAction SilentlyContinue)
)

$sphcPath = $null
foreach ($cand in $sphcCandidates) {
    if ($cand -and (Test-Path $cand)) {
        $sphcPath = $cand
        break
    }
}

if (-not $sphcPath) {
    Write-Host "[ERROR] SantientPHP compiler 'sphc' not found." -ForegroundColor Red
    exit 1
}

if (-not $env:SPH_HOME) {
    $resolvedDir = Split-Path -Parent $sphcPath
    $parentDir = Split-Path -Parent $resolvedDir
    if ((Split-Path -Leaf $parentDir) -eq "build") {
        $env:SPH_HOME = Split-Path -Parent $parentDir
    } else {
        $env:SPH_HOME = $parentDir
    }
}

$sphcVersionLine = (& $sphcPath --version 2>&1 | Select-Object -First 1)
if ($sphcVersionLine) {
    Write-Host "[INFO] Using $sphcVersionLine" -ForegroundColor DarkCyan
}

if ($Clean) {
    Write-Host "[CLEAN] Purging build artifacts..." -ForegroundColor Yellow
    Remove-Item "bin\game.exe" -Force -ErrorAction SilentlyContinue
    Remove-Item "*.s", "*.exe", "*.o", "*.res" -Force -ErrorAction SilentlyContinue
    Write-Host "[OK] Clean complete." -ForegroundColor Green
    if (-not $Run -and -not $CheckOnly -and -not $Test) { exit 0 }
}

if ($Test) {
    Write-Host "[TEST] Running automated framework test suite..." -ForegroundColor Cyan
    & "$PSScriptRoot\scripts\run_tests.ps1" -SphcPath $sphcPath
    exit $LASTEXITCODE
}

Write-Host "[1/2] Checking syntax and semantics ($Target)..." -ForegroundColor Cyan
& $sphcPath check $Target
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Semantic check failed." -ForegroundColor Red
    exit $LASTEXITCODE
}
Write-Host "[OK] Semantic validation passed." -ForegroundColor Green

if ($CheckOnly) { exit 0 }

if (-not (Test-Path "bin")) {
    New-Item -ItemType Directory -Path "bin" | Out-Null
}

# sphc v0.2.2 optimizer passes (-O1..-O3) exhibit Mem2Reg/DSE miscompilation on
# nested-if loop variables & value structs; default safely to -O0 unless overridden.
$opt = if ($DebugMode) { "-O0" } elseif ($PSBoundParameters.ContainsKey("OptLevel")) { $OptLevel } else { "-O0" }
Write-Host "[2/2] Compiling game engine binary ($Target, $opt --gui)..." -ForegroundColor Cyan

& $sphcPath build $Target --gui $opt -o bin/game.exe
if ($LASTEXITCODE -ne 0) {
    Write-Host "[ERROR] Build failed." -ForegroundColor Red
    exit $LASTEXITCODE
}

Write-Host "[OK] Build succeeded: bin/game.exe" -ForegroundColor Green

if ($Run) {
    Write-Host "`nLaunching game engine..." -ForegroundColor Magenta
    Start-Process -FilePath "bin/game.exe"
}
