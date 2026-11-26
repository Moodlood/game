# SantientPHP 2D Game Framework - Packaging & Distribution Script (v1.0.0)
[CmdletBinding()]
param (
    [string]$Target = "games/bigfoot/main.sph",
    [string]$Name = "bigfoot",
    [string]$OptLevel = "-O0",
    [switch]$Release,
    [switch]$DebugSymbols,
    [switch]$PackageAll,
    [switch]$SmokeTest
)

$ErrorActionPreference = "Stop"

$sphcPath = "C:\Users\waula\OneDrive\Desktop\santientphp\build\bin\sphc.exe"
if (-not (Test-Path $sphcPath)) {
    Write-Host "[ERROR] sphc not found at $sphcPath" -ForegroundColor Red
    exit 1
}
if (-not $env:SPH_HOME) {
    $env:SPH_HOME = "C:\Users\waula\OneDrive\Desktop\santientphp"
}

function Build-Package {
    param([string]$Entry, [string]$PkgName, [string]$Opt, [bool]$WithDebug, [bool]$DoSmoke)

    if (-not (Test-Path $Entry)) {
        Write-Host "[ERROR] Entry not found: $Entry" -ForegroundColor Red
        exit 1
    }

    Write-Host "[PKG] Checking $Entry ..." -ForegroundColor Cyan
    & $sphcPath check $Entry
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    $distDir = Join-Path $PSScriptRoot "..\dist\$PkgName"
    if (-not (Test-Path $distDir)) {
        New-Item -ItemType Directory -Path $distDir -Force | Out-Null
    }

    $exeOut = Join-Path $distDir "$PkgName.exe"
    $args = @("build", $Entry, "--gui", $Opt, "-o", $exeOut)
    if ($WithDebug) { $args += "-g" }

    Write-Host "[PKG] Building $exeOut ($Opt, debug=$WithDebug) ..." -ForegroundColor Cyan
    & $sphcPath @args
    if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

    # Stage shared assets & icon validation
    $assetsSrc = Join-Path $PSScriptRoot "..\assets"
    $assetsDst = Join-Path $distDir "assets"
    if (Test-Path $assetsSrc) {
        if (-not (Test-Path $assetsDst)) {
            New-Item -ItemType Directory -Path $assetsDst -Force | Out-Null
        }
        Copy-Item -Path "$assetsSrc\*" -Destination $assetsDst -Recurse -Force
    }

    $icoPath = Join-Path $assetsDst "icon.ico"
    if (-not (Test-Path $icoPath)) {
        Write-Host "[WARN] icon.ico missing from $assetsDst" -ForegroundColor Yellow
    }

    # Write package manifest
    $exeInfo = Get-Item $exeOut
    $manifest = @"
package=$PkgName
version=1.0.0
entry=$Entry
opt=$Opt
debug_symbols=$WithDebug
exe_bytes=$($exeInfo.Length)
icon_present=$(Test-Path $icoPath)
"@
    Set-Content -Path (Join-Path $distDir "package_manifest.txt") -Value $manifest

    if ($DoSmoke) {
        Write-Host "[SMOKE] Verifying launchable PE header for $exeOut ..." -ForegroundColor Yellow
        $bytes = [System.IO.File]::ReadAllBytes($exeOut)
        if ($bytes.Length -lt 1024 -or $bytes[0] -ne 0x4D -or $bytes[1] -ne 0x5A) {
            Write-Host "[FAIL] Invalid PE executable: $exeOut" -ForegroundColor Red
            exit 1
        }
        Write-Host "[SMOKE] OK ($($bytes.Length) bytes, valid MZ/PE)." -ForegroundColor Green
    }

    Write-Host "[OK] Packaged $PkgName -> $distDir" -ForegroundColor Green
}

$chosenOpt = if ($PSBoundParameters.ContainsKey("OptLevel")) { $OptLevel } elseif ($Release) { "-O3" } else { "-O0" }

if ($PackageAll) {
    $targets = @(
        @{ Entry = "games/bigfoot/main.sph";       Name = "bigfoot" },
        @{ Entry = "games/topdown_rpg/main.sph";   Name = "topdown_rpg" },
        @{ Entry = "games/space_shooter/main.sph"; Name = "space_shooter" },
        @{ Entry = "games/puzzle_game/main.sph";   Name = "puzzle_game" },
        @{ Entry = "studio/main.sph";              Name = "studio" }
    )
    foreach ($t in $targets) {
        # Note: -O0 is recommended for full GUI targets under sphc v0.2.2; pass -OptLevel -O3 to test aggressive opt
        Build-Package -Entry $t.Entry -PkgName $t.Name -Opt $chosenOpt -WithDebug:$DebugSymbols -DoSmoke:$SmokeTest
    }
} else {
    Build-Package -Entry $Target -PkgName $Name -Opt $chosenOpt -WithDebug:$DebugSymbols -DoSmoke:$SmokeTest
}

