#Requires -Version 5.1
# Didban Branch - Windows Online Installer Launcher
# Usage: irm https://raw.githubusercontent.com/mehdichamani/didban-release/main/install.ps1 | iex

& {
    $ErrorActionPreference = "Stop"
    [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12

    try {
        [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
        [Console]::InputEncoding  = [System.Text.Encoding]::UTF8
    } catch {}

    $InstallerName = "didban-setup-windows-x86_64.exe"
    $PrimaryUrl = "https://github.com/mehdichamani/didban-release/releases/latest/download/$InstallerName"
    $TempInstaller = Join-Path $env:TEMP $InstallerName

    Write-Host "`n  Didban Branch Windows Installer Launcher" -ForegroundColor Cyan
    Write-Host "  Downloading $InstallerName..." -ForegroundColor White

    $urls = @($PrimaryUrl)
    if ($env:DIDBAN_MIRROR_URL) {
        $urls += "$($env:DIDBAN_MIRROR_URL.TrimEnd('/'))/$InstallerName"
    }

    $downloaded = $false
    foreach ($url in $urls) {
        try {
            Invoke-WebRequest -Uri $url -OutFile $TempInstaller -TimeoutSec 60 -UseBasicParsing
            if ((Test-Path $TempInstaller) -and ((Get-Item $TempInstaller).Length -gt 0)) {
                $downloaded = $true
                break
            }
        } catch {
            Write-Host "  Failed from $url : $($_.Exception.Message)" -ForegroundColor Yellow
        }
    }

    if (-not $downloaded) {
        throw "Could not download $InstallerName from GitHub or mirror."
    }

    Write-Host "  Launching installer..." -ForegroundColor Green
    Start-Process -FilePath $TempInstaller -Wait
}
