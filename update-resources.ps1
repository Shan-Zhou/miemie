if (Get-Command "makepri.exe" -ErrorAction SilentlyContinue) {
    Write-Host "🐐 makepri is already available! No need to load VS environment." -ForegroundColor Green
}
else {
    Write-Host "🐐 makepri not found. Loading VS environment..." -ForegroundColor Yellow

    $programFiles = ${env:ProgramFiles(x86)}
    $vswherePath = Join-Path $programFiles "Microsoft Visual Studio\Installer\vswhere.exe"
    if (-not (Test-Path $vswherePath)) {
        Write-Error "vswhere.exe not found at $vswherePath"
        Exit 1
    }
    $vsInstallPath = & $vswherePath -latest -prerelease -products * -property installationPath
    if (-not (Test-Path $vsInstallPath)) {
        Write-Error "Visual Studio installation not found."
        Exit 1
    }
    $modulePath = Join-Path $vsInstallPath "Common7\Tools\Microsoft.VisualStudio.DevShell.dll"
    if (-not (Test-Path $modulePath)) {
        Write-Error "Microsoft.VisualStudio.DevShell.dll not found at $modulePath"
        Exit 1
    }
    Import-Module $modulePath
    Enter-VsDevShell -VsInstallPath $vsInstallPath -SkipAutomaticLocation
}

makepri createconfig /cf zig-out/bin/priconfig.xml /dq en-US
makepri new /pr .\zig-out\bin\ /cf .\zig-out\bin\priconfig.xml /of .\zig-out\bin\resources.pri