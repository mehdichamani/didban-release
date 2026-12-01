#Requires -Version 5.1
<#
.SYNOPSIS
    Didban Branch - Windows Online Installer Launcher
.DESCRIPTION
    Downloads and launches the lightweight Didban Windows installer (didban-setup-windows-x86_64.exe)
    from the official release repository (mehdichamani/didban-release).
.EXAMPLE
    irm https://raw.githubusercontent.com/mehdichamani/didban-release/main/install.ps1 | iex
#>
[CmdletBinding()]
param(
    [switch]$Silent,
    [string]$MirrorUrl = ""
)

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
if (-not [string]::IsNullOrWhiteSpace($MirrorUrl)) {
    $urls += "$($MirrorUrl.TrimEnd('/'))/$InstallerName"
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
$argList = if ($Silent) { @("/SILENT") } else { @() }
if ($argList.Count -gt 0) {
    Start-Process -FilePath $TempInstaller -ArgumentList $argList -Wait
} else {
    Start-Process -FilePath $TempInstaller -Wait
}
