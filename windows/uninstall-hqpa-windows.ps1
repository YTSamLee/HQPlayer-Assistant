#requires -Version 5.1
<#
HQPlayer Assistant (HQPA) - Windows x64 uninstaller

Fixed installation directory:
  C:\HQPA

Run from an elevated PowerShell window:
  Set-ExecutionPolicy -Scope Process Bypass
  .\uninstall-hqpa-windows.ps1

Options:
  1 - Remove the service and HQPA executable/service wrapper; preserve data.
  2 - Remove the service and the entire C:\HQPA directory.
  3 - Cancel without changes.
#>

$ErrorActionPreference = 'Stop'

$InstallDir   = 'C:\HQPA'
$ServiceId    = 'HQPlayerAssistant'
$WrapperName  = 'hqpa-service.exe'
$BinaryName   = 'hqpa-win-x64.exe'
$WrapperXml   = 'hqpa-service.xml'

function Write-Info([string]$Message) {
    Write-Host "[HQPA] $Message" -ForegroundColor Cyan
}
function Write-Warn([string]$Message) {
    Write-Host "[HQPA] WARNING: $Message" -ForegroundColor Yellow
}
function Stop-Uninstall([string]$Message) {
    throw $Message
}
function Test-IsAdministrator {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

try {
    Write-Host ''
    Write-Host 'HQPlayer Assistant Windows Uninstaller'
    Write-Host "Installation directory: $InstallDir"
    Write-Host "Windows service:        $ServiceId"
    Write-Host ''

    if (-not (Test-IsAdministrator)) {
        Stop-Uninstall 'Administrator privileges are required. Open PowerShell with Run as administrator and run this script again.'
    }

    if (Test-Path -LiteralPath $InstallDir) {
        $existingItem = Get-Item -LiteralPath $InstallDir -Force
        if (($existingItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            Stop-Uninstall "$InstallDir is a reparse point or symbolic link. Refusing to modify it."
        }
    }

    Write-Host 'Choose what to remove:'
    Write-Host '  1) Remove HQPA service and executable(s); keep configuration and user data (default)'
    Write-Host "  2) Remove the service and the entire $InstallDir directory, including all data"
    Write-Host '  3) Cancel without making changes'
    Write-Host ''

    $choice = Read-Host 'Selection [1]'
    if ([string]::IsNullOrWhiteSpace($choice)) { $choice = '1' }

    switch ($choice) {
        '1' { $RemoveAll = $false }
        '2' {
            Write-Host ''
            Write-Warn "This permanently deletes all files under $InstallDir, including:"
            Write-Host '  - hqpa.args and other configuration files'
            Write-Host '  - hqplayer.json, jellyfin.json and other settings'
            Write-Host '  - locallibrary.db and other databases'
            Write-Host '  - PlaylistFiles, playlists and logs'
            Write-Host '  - All remaining files in the installation directory'
            Write-Host ''
            $confirmation = Read-Host "Type 'DELETE C:\HQPA' to confirm complete removal"
            if ($confirmation -cne 'DELETE C:\HQPA') {
                Write-Info 'Confirmation did not match. No changes were made.'
                exit 0
            }
            $RemoveAll = $true
        }
        '3' {
            Write-Info 'Cancelled. No changes were made.'
            exit 0
        }
        default {
            Stop-Uninstall 'Invalid selection. No changes were made.'
        }
    }

    $WrapperPath = Join-Path $InstallDir $WrapperName
    $service = Get-Service -Name $ServiceId -ErrorAction SilentlyContinue

    if ($service) {
        Write-Info 'Stopping HQPA Windows service...'
        if ($service.Status -ne 'Stopped') {
            Stop-Service -Name $ServiceId -Force
            $service = Get-Service -Name $ServiceId
            $service.WaitForStatus('Stopped', [TimeSpan]::FromSeconds(45))
        }

        if (Test-Path -LiteralPath $WrapperPath -PathType Leaf) {
            Write-Info 'Unregistering HQPA Windows service through WinSW...'
            & $WrapperPath uninstall
            if ($LASTEXITCODE -ne 0) {
                Stop-Uninstall "WinSW uninstall failed (exit code $LASTEXITCODE). No installation files were removed."
            }
        }
        else {
            Write-Warn 'WinSW executable is missing; removing the registered service through Service Control Manager.'
            & sc.exe delete $ServiceId | Out-Null
            if ($LASTEXITCODE -ne 0) {
                Stop-Uninstall "sc.exe delete failed (exit code $LASTEXITCODE). No installation files were removed."
            }
        }

        $deadline = (Get-Date).AddSeconds(20)
        do {
            Start-Sleep -Milliseconds 500
            $service = Get-Service -Name $ServiceId -ErrorAction SilentlyContinue
        } while ($service -and (Get-Date) -lt $deadline)

        if ($service) {
            Stop-Uninstall "The service $ServiceId is still registered or pending deletion. No installation files were removed."
        }
    }
    else {
        Write-Info 'HQPA Windows service is not registered.'
    }

    if (Test-Path -LiteralPath $InstallDir -PathType Container) {
        if ($RemoveAll) {
            Remove-Item -LiteralPath $InstallDir -Recurse -Force
            Write-Info "Removed the complete $InstallDir directory."
        }
        else {
            $filesToRemove = @(
                (Join-Path $InstallDir $BinaryName),
                $WrapperPath,
                (Join-Path $InstallDir $WrapperXml)
            )
            foreach ($file in $filesToRemove) {
                if (Test-Path -LiteralPath $file -PathType Leaf) {
                    Remove-Item -LiteralPath $file -Force
                }
            }
            Write-Info 'Removed HQPA executable and Windows service wrapper files.'
            Write-Info "Preserved configuration, databases, playlists, logs and other files in $InstallDir."
        }
    }
    else {
        Write-Info "$InstallDir does not exist; no installation files to remove."
    }

    Write-Host ''
    $remainingService = Get-Service -Name $ServiceId -ErrorAction SilentlyContinue
    if ($remainingService) {
        Write-Warn "The service still appears registered: $ServiceId"
    }
    else {
        Write-Info 'HQPA Windows service has been removed.'
    }

    if (Test-Path -LiteralPath $InstallDir -PathType Container) {
        Write-Info "Remaining files are preserved at: $InstallDir"
    }
    else {
        Write-Info 'HQPA installation directory is absent.'
    }

    Write-Info 'Uninstall operation finished.'
}
catch {
    Write-Host ''
    Write-Host "[HQPA] ERROR: $($_.Exception.Message)" -ForegroundColor Red
    exit 1
}
