param (
    [string]$SphcPath = "C:\Users\waula\OneDrive\Desktop\santientphp\build\bin\sphc.exe"
)

$ErrorActionPreference = "Stop"

if (-not (Test-Path $SphcPath)) {
    Write-Host "[ERROR] sphc not found at $SphcPath" -ForegroundColor Red
    exit 1
}

if (-not $env:SPH_HOME) {
    $env:SPH_HOME = "C:\Users\waula\OneDrive\Desktop\santientphp"
}

$binDir = Join-Path $PSScriptRoot "..\bin\tests"
if (-not (Test-Path $binDir)) {
    New-Item -ItemType Directory -Path $binDir | Out-Null
}

# Note: sphc v0.2.2 optimizer (-O1..-O3) has known DSE/SLF bugs on chained value-returned
# structs, inline f32x4 temporaries (test_math), and stack-allocated interface fat-pointer
# temporaries (test_scene_mgr_events). Those two validate at -O0 while core, tile_grid,
# lifecycle, and scene_ecs validate at -O2.
$tests = @(
    @{ Path = "tests/framework/test_math.sph";             Opt = "-O0" },
    @{ Path = "tests/framework/test_core.sph";             Opt = "-O2" },
    @{ Path = "tests/framework/test_tile_grid.sph";        Opt = "-O2" },
    @{ Path = "tests/framework/test_engine_lifecycle.sph"; Opt = "-O2" },
    @{ Path = "tests/framework/test_scene_ecs.sph";        Opt = "-O2" },
    @{ Path = "tests/framework/test_scene_mgr_events.sph"; Opt = "-O0" },
    @{ Path = "tests/framework/test_gfx.sph";              Opt = "-O0" },
    @{ Path = "tests/framework/test_gfx_bench.sph";        Opt = "-O2" },
    @{ Path = "tests/framework/test_physics.sph";          Opt = "-O0" },
    @{ Path = "tests/framework/test_assets.sph";           Opt = "-O0" },
    @{ Path = "tests/framework/test_anim_audio_input.sph"; Opt = "-O0" },
    @{ Path = "tests/framework/test_gameplay.sph";         Opt = "-O0" },
    @{ Path = "tests/framework/test_ui.sph";               Opt = "-O0" },
    @{ Path = "tests/framework/test_studio.sph";           Opt = "-O0" },
    @{ Path = "tests/framework/test_perf_soak.sph";        Opt = "-O0" },
    @{ Path = "tests/framework/test_games_validation.sph"; Opt = "-O0" }
)

$passed = 0
$failed = 0

foreach ($t in $tests) {
    $testSrc = $t.Path
    $opt = $t.Opt
    $name = [System.IO.Path]::GetFileNameWithoutExtension($testSrc)
    $exePath = Join-Path $binDir "$name.exe"

    Write-Host "[CHECK] $testSrc" -ForegroundColor Cyan
    & $SphcPath check $testSrc
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[FAIL] Semantic check failed: $testSrc" -ForegroundColor Red
        $failed++
        continue
    }

    Write-Host "[BUILD] $testSrc ($opt) -> $exePath" -ForegroundColor Cyan
    & $SphcPath build $testSrc $opt -o $exePath
    if ($LASTEXITCODE -ne 0) {
        Write-Host "[FAIL] Build failed: $testSrc" -ForegroundColor Red
        $failed++
        continue
    }

    Write-Host "[RUN]   $exePath" -ForegroundColor Yellow
    $proc = Start-Process -FilePath $exePath -Wait -PassThru -NoNewWindow
    if ($proc.ExitCode -ne 0) {
        Write-Host "[FAIL] Runtime assertions failed: $name (exit $($proc.ExitCode))" -ForegroundColor Red
        $failed++
    } else {
        $passed++
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor DarkGray
Write-Host "Framework Test Summary: $passed passed, $failed failed" -ForegroundColor $(if ($failed -eq 0) { "Green" } else { "Red" })
Write-Host "========================================" -ForegroundColor DarkGray

if ($failed -gt 0) { exit 1 }
exit 0
