#requires -Version 5.1
<#
HQPlayer Assistant (HQPA) - Windows x64 installer

Files required beside this script:
  install-hqpa-windows.ps1
  hqpa-win-x64.zip

Fixed installation directory:
  C:\HQPA

The installer uses PowerShell Expand-Archive and downloads the pinned WinSW
x64 service wrapper from the official WinSW GitHub release. The WinSW binary
is SHA-256 verified before use.

Run from an elevated PowerShell window:
  Set-ExecutionPolicy -Scope Process Bypass
  .\install-hqpa-windows.ps1
#>

$ErrorActionPreference = 'Stop'

$InstallDir    = 'C:\HQPA'
$ArchiveName   = 'hqpa-win-x64.zip'
$BinaryName    = 'hqpa-win-x64.exe'
$ServiceId     = 'HQPlayerAssistant'
$ServiceName   = 'HQPlayer Assistant'
$WrapperName   = 'hqpa-service.exe'
$WrapperXml    = 'hqpa-service.xml'
$ArgsFileName  = 'hqpa.args'
$LogDirName    = 'logs'

# Pinned stable WinSW release and its published SHA-256.
$WinSWVersion  = '2.15.0'
$WinSWUrl      = 'https://github.com/winsw/winsw/releases/download/v2.15.0/WinSW-x64.exe'
$WinSWSha256   = '224bc2a25e9a7897cd465fa77e1e042d8fe317e48ab45c6f8ae1f15452f8f99a'

$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$ArchivePath = Join-Path $ScriptDir $ArchiveName
$TempDir = Join-Path ([IO.Path]::GetTempPath()) ("HQPA-Install-" + [guid]::NewGuid().ToString('N'))

function Write-Info([string]$Message) {
    Write-Host "[HQPA] $Message" -ForegroundColor Cyan
}
function Write-Warn([string]$Message) {
    Write-Host "[HQPA] WARNING: $Message" -ForegroundColor Yellow
}
function Stop-Install([string]$Message) {
    throw $Message
}
function Test-IsAdministrator {
    $identity = [Security.Principal.WindowsIdentity]::GetCurrent()
    $principal = New-Object Security.Principal.WindowsPrincipal($identity)
    return $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}
function Test-ValidPort([string]$Value) {
    if ($Value -notmatch '^\d{1,5}$') { return $false }
    $number = [int]$Value
    return ($number -ge 1 -and $number -le 65535)
}
function Test-ValidAddress([string]$Value) {
    if ($Value -notmatch '^(?:[A-Za-z0-9._-]+:\d{1,5}|\[[0-9A-Fa-f:]+\]:\d{1,5})$') {
        return $false
    }
    $portText = ($Value -split ':')[-1].TrimEnd(']')
    if ($portText -notmatch '^\d{1,5}$') { return $false }
    $port = [int]$portText
    return ($port -ge 1 -and $port -le 65535)
}
function Read-DefaultValue([string]$Prompt, [string]$Default) {
    $value = Read-Host "$Prompt [$Default]"
    if ([string]::IsNullOrWhiteSpace($value)) { return $Default }
    return $value.Trim()
}
function Invoke-WinSW([string]$WrapperPath, [string[]]$Arguments) {
    & $WrapperPath @Arguments
    if ($LASTEXITCODE -ne 0) {
        Stop-Install "WinSW command failed (exit code $LASTEXITCODE): $($Arguments -join ' ')"
    }
}
function Set-HQPAArguments {
    $argsPath = Join-Path $InstallDir $ArgsFileName

    if ((Test-Path -LiteralPath $argsPath -PathType Leaf) -and
        (Get-Content -LiteralPath $argsPath -ErrorAction Stop | Where-Object { -not [string]::IsNullOrWhiteSpace($_) })) {
        Write-Info "Existing startup arguments found; preserving $argsPath."
        $saved = @(Get-Content -LiteralPath $argsPath | Where-Object { -not [string]::IsNullOrWhiteSpace($_) } | ForEach-Object { $_.Trim() })
        foreach ($arg in $saved) {
            if ($arg -notmatch '^--(?:port|jellyfin-uri|http-playtransport|roon-address|roon-extension-address)=[^\s"]+$') {
                Stop-Install "Unsupported or malformed argument in ${argsPath}: $arg"
            }
        }
        return $saved
    }

    Write-Info 'Configure HQPA startup arguments. Press Enter to accept defaults.'

    do {
        $httpPort = Read-DefaultValue 'HTTP port' '7777'
        if (-not (Test-ValidPort $httpPort)) { Write-Warn 'Enter a port from 1 to 65535.' }
    } while (-not (Test-ValidPort $httpPort))

    do {
        $jellyfinMode = Read-DefaultValue 'Jellyfin URI mode (local/httpstream)' 'local'
        if ($jellyfinMode -notin @('local', 'httpstream')) { Write-Warn 'Enter local or httpstream.' }
    } while ($jellyfinMode -notin @('local', 'httpstream'))

    do {
        $playTransport = Read-DefaultValue 'HTTP play transport (add/upload)' 'add'
        if ($playTransport -notin @('add', 'upload')) { Write-Warn 'Enter add or upload.' }
    } while ($playTransport -notin @('add', 'upload'))

    do {
        $roonAddress = Read-Host 'Roon Core Display address (IP:port, optional, e.g. 192.168.200.250:9330)'
        $roonAddress = $roonAddress.Trim()
        if ($roonAddress -and -not (Test-ValidAddress $roonAddress)) {
            Write-Warn 'Enter a valid host:port or [IPv6]:port, or leave blank.'
        }
    } while ($roonAddress -and -not (Test-ValidAddress $roonAddress))

    do {
        $roonGatewayAddress = Read-Host 'Roon Extension Gateway address (IP:port, optional, e.g. 192.168.200.250:9333)'
        $roonGatewayAddress = $roonGatewayAddress.Trim()
        if ($roonGatewayAddress -and -not (Test-ValidAddress $roonGatewayAddress)) {
            Write-Warn 'Enter a valid host:port or [IPv6]:port, or leave blank.'
        }
    } while ($roonGatewayAddress -and -not (Test-ValidAddress $roonGatewayAddress))

    $newArgs = @(
        "--port=$httpPort"
        "--jellyfin-uri=$jellyfinMode"
        "--http-playtransport=$playTransport"
    )
    if ($roonAddress) { $newArgs += "--roon-address=$roonAddress" }
    if ($roonGatewayAddress) { $newArgs += "--roon-extension-address=$roonGatewayAddress" }

    Set-Content -LiteralPath $argsPath -Value $newArgs -Encoding UTF8
    return $newArgs
}

try {
    Write-Host ''
    Write-Host 'HQPlayer Assistant Windows x64 Installer'
    Write-Host "Target directory: $InstallDir"
    Write-Host "Package:          $ArchiveName"
    Write-Host ''

    if (-not (Test-IsAdministrator)) {
        Stop-Install 'Administrator privileges are required. Open PowerShell with Run as administrator and run this script again.'
    }
    if (-not [Environment]::Is64BitOperatingSystem) {
        Stop-Install 'This installer requires 64-bit Windows.'
    }
    $nativeArchitecture = if ($env:PROCESSOR_ARCHITEW6432) {
        $env:PROCESSOR_ARCHITEW6432
    }
    else {
        $env:PROCESSOR_ARCHITECTURE
    }
    if ($nativeArchitecture -ne 'AMD64') {
        Stop-Install "This installer supports Windows x64 only. Detected architecture: $nativeArchitecture"
    }
    if (-not (Test-Path -LiteralPath $ArchivePath -PathType Leaf)) {
        Stop-Install "Package not found beside the installer: $ArchivePath"
    }

    if (Test-Path -LiteralPath $InstallDir) {
        $existingItem = Get-Item -LiteralPath $InstallDir -Force
        if (($existingItem.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) {
            Stop-Install "$InstallDir is a reparse point or symbolic link. Resolve it manually before installing."
        }
    }

    # Verify the ZIP contains flat entries only. HQPA release archives are
    # expected to place hqpa-win-x64.exe at the archive root.
    Add-Type -AssemblyName System.IO.Compression.FileSystem
    $zip = [IO.Compression.ZipFile]::OpenRead($ArchivePath)
    try {
        $exeEntryFound = $false
        foreach ($entry in $zip.Entries) {
            if ($entry.FullName.Contains('/') -or $entry.FullName.Contains('\') -or
                [IO.Path]::IsPathRooted($entry.FullName) -or $entry.FullName -match '(^|[\\/])\.\.([\\/]|$)') {
                Stop-Install "Unexpected path in ZIP package: $($entry.FullName). The HQPA ZIP must contain files without directory paths."
            }
            if ($entry.FullName -eq $BinaryName) { $exeEntryFound = $true }
        }
        if (-not $exeEntryFound) {
            Stop-Install "The ZIP package does not contain $BinaryName at its root."
        }
    }
    finally {
        $zip.Dispose()
    }

    New-Item -ItemType Directory -Path $TempDir -Force | Out-Null
    $StageDir = Join-Path $TempDir 'package'
    New-Item -ItemType Directory -Path $StageDir -Force | Out-Null
    Expand-Archive -LiteralPath $ArchivePath -DestinationPath $StageDir -Force

    $StagedBinary = Join-Path $StageDir $BinaryName
    if (-not (Test-Path -LiteralPath $StagedBinary -PathType Leaf)) {
        Stop-Install "Expected executable was not extracted: $BinaryName"
    }

    # Reuse a previously installed, checksum-matching WinSW binary. Otherwise
    # download the pinned official release and verify its published SHA-256.
    $WrapperPath = Join-Path $InstallDir $WrapperName
    $WrapperToInstall = Join-Path $TempDir $WrapperName
    $UseExistingWrapper = $false

    if (Test-Path -LiteralPath $WrapperPath -PathType Leaf) {
        $existingHash = (Get-FileHash -LiteralPath $WrapperPath -Algorithm SHA256).Hash.ToLowerInvariant()
        if ($existingHash -eq $WinSWSha256) {
            $UseExistingWrapper = $true
            Write-Info "Using existing WinSW v$WinSWVersion."
        }
    }

    if (-not $UseExistingWrapper) {
        Write-Info "Downloading WinSW v$WinSWVersion from the official release..."
        [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
        Invoke-WebRequest -Uri $WinSWUrl -OutFile $WrapperToInstall -UseBasicParsing
        $downloadHash = (Get-FileHash -LiteralPath $WrapperToInstall -Algorithm SHA256).Hash.ToLowerInvariant()
        if ($downloadHash -ne $WinSWSha256) {
            Stop-Install "WinSW SHA-256 verification failed. Expected $WinSWSha256; received $downloadHash."
        }
    }

    $CurrentUser = [Security.Principal.WindowsIdentity]::GetCurrent().Name
    Write-Info "Installer account: $CurrentUser"
    Write-Info "The Windows service will be configured to run under this user account."
    Write-Info 'Use this account and its Windows account password when WinSW prompts during first-time service installation.'
    Write-Info 'A Windows Hello PIN is not the account password.'

    New-Item -ItemType Directory -Path $InstallDir -Force | Out-Null
    New-Item -ItemType Directory -Path (Join-Path $InstallDir $LogDirName) -Force | Out-Null

    # Grant the installing user Modify access; keep Administrators and SYSTEM
    # with Full Control. This lets HQPA update its own database and playlists.
    & icacls.exe $InstallDir /inheritance:e /grant:r `
        "${CurrentUser}:(OI)(CI)M" `
        '*S-1-5-32-544:(OI)(CI)F' `
        '*S-1-5-18:(OI)(CI)F' /T /C | Out-Null
    if ($LASTEXITCODE -ne 0) {
        Stop-Install "Could not configure permissions on $InstallDir (icacls exit code $LASTEXITCODE)."
    }

    $service = Get-Service -Name $ServiceId -ErrorAction SilentlyContinue
    $ServiceAlreadyInstalled = ($null -ne $service)

    # Stop the old service before replacing its executable or wrapper.
    if ($ServiceAlreadyInstalled) {
        Write-Info 'Existing HQPA service detected. Stopping it before upgrade...'
        if ($service.Status -ne 'Stopped') {
            Stop-Service -Name $ServiceId -Force
            $service = Get-Service -Name $ServiceId
            $service.WaitForStatus('Stopped', [TimeSpan]::FromSeconds(45))
        }
    }

    # Replace only the HQPA executable. All existing configuration and data
    # files in C:\HQPA remain untouched.
    Copy-Item -LiteralPath $StagedBinary -Destination (Join-Path $InstallDir $BinaryName) -Force

    if (-not $UseExistingWrapper) {
        Copy-Item -LiteralPath $WrapperToInstall -Destination $WrapperPath -Force
    }

    $Arguments = @(Set-HQPAArguments)
    if ($Arguments.Count -eq 0) {
        Stop-Install 'No HQPA startup arguments were configured.'
    }
    foreach ($arg in $Arguments) {
        if ($arg -notmatch '^--(?:port|jellyfin-uri|http-playtransport|roon-address|roon-extension-address)=[^\s"]+$') {
            Stop-Install "Invalid HQPA startup argument: $arg"
        }
    }

    $xmlArguments = [System.Security.SecurityElement]::Escape(($Arguments -join ' '))
    $xml = @"
<?xml version="1.0" encoding="utf-8"?>
<service>
  <id>$ServiceId</id>
  <name>$ServiceName</name>
  <description>HQPlayer Assistant Web Application</description>
  <executable>%BASE%\$BinaryName</executable>
  <arguments>$xmlArguments</arguments>
  <workingdirectory>%BASE%</workingdirectory>
  <startmode>Automatic</startmode>
  <stoptimeout>30 sec</stoptimeout>
  <onfailure action="restart" delay="5 sec" />
  <resetfailure>1 hour</resetfailure>
  <logpath>%BASE%\$LogDirName</logpath>
  <log mode="roll" />
  <hidewindow>true</hidewindow>
  <serviceaccount>
    <prompt>console</prompt>
    <allowservicelogon>true</allowservicelogon>
  </serviceaccount>
</service>
"@
    $xmlPath = Join-Path $InstallDir $WrapperXml
    Set-Content -LiteralPath $xmlPath -Value $xml -Encoding UTF8

    if (-not $ServiceAlreadyInstalled) {
        Write-Host ''
        Write-Host 'WinSW will now prompt for the Windows service account.' -ForegroundColor Yellow
        Write-Host "Enter: $CurrentUser"
        Write-Host 'Then enter that Windows account password (not the Windows Hello PIN).'
        Write-Host ''
        Invoke-WinSW -WrapperPath $WrapperPath -Arguments @('install')
    }
    else {
        Write-Info 'Existing Windows service registration and service account are preserved.'
    }

    Invoke-WinSW -WrapperPath $WrapperPath -Arguments @('start')

    $deadline = (Get-Date).AddSeconds(30)
    do {
        Start-Sleep -Seconds 2
        $service = Get-Service -Name $ServiceId -ErrorAction SilentlyContinue
        if ($service -and $service.Status -eq 'Running') { break }
    } while ((Get-Date) -lt $deadline)

    if (-not $service -or $service.Status -ne 'Running') {
        Write-Warn 'HQPA service did not reach Running state. Recent WinSW logs may be available in C:\HQPA\logs.'
        if ($service) { Write-Warn "Current service state: $($service.Status)" }
        Stop-Install 'Service startup could not be confirmed.'
    }

    $portArg = $Arguments | Where-Object { $_ -like '--port=*' } | Select-Object -First 1
    $webPort = if ($portArg) { $portArg.Substring(7) } else { '7777' }

    Write-Host ''
    Write-Info 'Installation/upgrade completed successfully.'
    Write-Host "Install directory: C:\HQPA"
    Write-Host "Service:           $ServiceName ($ServiceId)"
    Write-Host "Run as:            $CurrentUser"
    Write-Host "Web interface:     http://<Windows-IP>:$webPort"
    Write-Host ''
    Write-Host 'Service commands:'
    Write-Host '  Get-Service HQPlayerAssistant'
    Write-Host '  Start-Service HQPlayerAssistant'
    Write-Host '  Stop-Service HQPlayerAssistant'
    Write-Host '  Restart-Service HQPlayerAssistant'
    Write-Host ''
    Write-Host "Startup arguments: $InstallDir\$ArgsFileName"
    Write-Host "Service logs:      $InstallDir\$LogDirName"
}
catch {
    Write-Host ''
    Write-Host "[HQPA] ERROR: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host 'If an existing service was stopped before the error, check it with: Get-Service HQPlayerAssistant'
    exit 1
}
finally {
    if (Test-Path -LiteralPath $TempDir) {
        Remove-Item -LiteralPath $TempDir -Recurse -Force -ErrorAction SilentlyContinue
    }
}
