$root = "D:\WORK\next-learn"

$apps = @(
    "basics\api-routes-starter",
    "basics\assets-metadata-css-starter",
    "basics\basics-final",
    "basics\data-fetching-starter",
    "basics\demo",
    "basics\dynamic-routes-starter",
    "basics\dynamic-routes-step-1",
    "basics\learn-starter",
    "basics\navigate-between-pages-starter",
    "basics\typescript-final",
    "seo",
    "seo\demo"
)

$total = $apps.Count
$current = 0

foreach ($app in $apps) {
    $current++
    $path = Join-Path $root $app

    Write-Host ""
    Write-Host "[$current/$total] Installing: $app" -ForegroundColor Cyan
    Write-Host "  Path: $path" -ForegroundColor Gray

    if (-Not (Test-Path $path)) {
        Write-Host "  [SKIP] Folder not found!" -ForegroundColor Yellow
        continue
    }

    if (-Not (Test-Path (Join-Path $path "package.json"))) {
        Write-Host "  [SKIP] No package.json found!" -ForegroundColor Yellow
        continue
    }

    Push-Location $path
    try {
        pnpm install --ignore-scripts 2>&1
        if ($LASTEXITCODE -eq 0) {
            Write-Host "  [OK] Done!" -ForegroundColor Green
        } else {
            Write-Host "  [ERROR] pnpm install failed (exit code: $LASTEXITCODE)" -ForegroundColor Red
        }
    } catch {
        Write-Host "  [ERROR] $_" -ForegroundColor Red
    } finally {
        Pop-Location
    }
}

Write-Host ""
Write-Host "========================================" -ForegroundColor White
Write-Host "All done! $total apps processed." -ForegroundColor Green
