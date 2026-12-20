# HQPlayer Assistant (HQPA) --- Platform Installation Guide

**Version: 1.2.261220**

------------------------------------------------------------------------

## 1. Platform: Linux x64

### Attachments

-   `hqpa-linux-x64.tar.gz`
-   `install-hqpa-linux.sh`
-   `uninstall-hqpa-linux.sh`

### Archive contents

-   `hqpa-linux-x64`

### Installation

1.  Download all files and place them in the same directory.
2.  Open a terminal and execute:

``` bash
chmod +x install-hqpa-linux.sh uninstall-hqpa-linux.sh
sudo ./install-hqpa-linux.sh
```

The installer automatically:

-   Detects the Linux architecture.
-   Installs HQPA into `/opt/hqpa`.
-   Configures a systemd service running under the current user.
-   Prompts for startup parameters.
-   Enables automatic startup and restart on failure.

### Startup Parameters

-   HTTP Port (default: `7777`)
-   Jellyfin URI Mode (default: `local`)
-   HTTP Play Transport (default: `add`)
-   Roon Core Display Address (optional)
-   Roon Extension Gateway Address (optional; only for Roon Playing)

Parameters are stored in `/opt/hqpa/hqpa.env`.

### Access HQPA

``` text
http://<Linux-IP>:7777
```

### Service Management

``` bash
sudo systemctl status hqpa
sudo systemctl start hqpa
sudo systemctl stop hqpa
sudo systemctl restart hqpa
sudo journalctl -u hqpa -f
```

### Upgrade

Download the new `hqpa-linux-x64.tar.gz`, place it beside the installer,
and run:

``` bash
sudo ./install-hqpa-linux.sh
```

The installer stops the existing service and replaces the HQPA
executable. Existing configuration, databases, playlists, startup
parameters, and other files are preserved.

### Uninstallation

``` bash
sudo ./uninstall-hqpa-linux.sh
```

Choose one of the following:

1.  Remove the service and executable while preserving configuration and
    user data.
2.  Completely remove `/opt/hqpa`, including all configuration and user
    data (requires confirmation).
3.  Cancel without making changes.

------------------------------------------------------------------------

## 2. Platform: Linux ARM64

### Attachments

-   `hqpa-linux-arm64.tar.gz`
-   `install-hqpa-linux.sh`
-   `uninstall-hqpa-linux.sh`

### Archive contents

-   `hqpa-linux-arm64`

### Installation

1.  Download all files and place them in the same directory.
2.  Open a terminal and execute:

``` bash
chmod +x install-hqpa-linux.sh uninstall-hqpa-linux.sh
sudo ./install-hqpa-linux.sh
```

The installer automatically detects ARM64 and selects the corresponding
executable.

Installation, startup parameter configuration, service management,
upgrade, and uninstallation are otherwise identical to Linux x64.

**Installation directory:** `/opt/hqpa`\
**Service management:** systemd\
**Runtime:** Standalone executable. No Node.js installation required.

------------------------------------------------------------------------

## 3. Platform: macOS ARM64

### Attachments

-   `hqpa-macos-arm64.tar.gz`
-   `install-hqpa-macos.sh`
-   `uninstall-hqpa-macos.sh`

### Archive contents

-   `hqpa-macos-arm64`

### Installation

1.  Download all files and place them in the same directory.
2.  Open Terminal and execute:

``` bash
chmod +x install-hqpa-macos.sh uninstall-hqpa-macos.sh
sudo ./install-hqpa-macos.sh
```

The installer automatically:

-   Installs HQPA into `/opt/hqpa`.
-   Configures a system LaunchDaemon (not a LaunchAgent).
-   Runs the service under the user who invoked `sudo`, not as root.
-   Prompts for startup parameters.
-   Enables automatic startup and restart on failure.

### Startup Parameters

-   HTTP Port (default: `7777`)
-   Jellyfin URI Mode (default: `local`)
-   HTTP Play Transport (default: `add`)
-   Roon Core Display Address (optional)
-   Roon Extension Gateway Address (optional; only for Roon Playing)

Parameters are stored in `/opt/hqpa/hqpa.args`.

### Access HQPA

``` text
http://<Mac-IP>:7777
```

### Service Management

``` bash
# Check service status
sudo launchctl print system/com.hqpa.server

# Start or restart the service
sudo launchctl kickstart -k system/com.hqpa.server

# Stop the service
sudo launchctl bootout system/com.hqpa.server
```

Service logs:

-   `/opt/hqpa/logs/hqpa.log`
-   `/opt/hqpa/logs/hqpa-error.log`

### Upgrade

Download the new `hqpa-macos-arm64.tar.gz`, place it beside the
installer, and run:

``` bash
sudo ./install-hqpa-macos.sh
```

The installer stops the existing LaunchDaemon and replaces the HQPA
executable. Existing configuration, databases, playlists, startup
parameters, and other files are preserved.

### Uninstallation

``` bash
sudo ./uninstall-hqpa-macos.sh
```

Choose one of the following:

1.  Remove the LaunchDaemon and executable while preserving
    configuration and user data.
2.  Completely remove `/opt/hqpa`, including all configuration and user
    data (requires confirmation).
3.  Cancel without making changes.

**Installation directory:** `/opt/hqpa`\
**Service management:** LaunchDaemon\
**Runtime:** Standalone executable. No Node.js installation required.

------------------------------------------------------------------------

## 4. Platform: Windows x64

### Attachments

-   `hqpa-win-x64.zip`
-   `install-hqpa-windows.ps1`
-   `uninstall-hqpa-windows.ps1`

### Archive contents

-   `hqpa-win-x64.exe`

### Installation

1.  Download all three files and place them in the same directory.
2.  Open PowerShell as Administrator.
3.  If script execution is blocked, unblock the downloaded scripts:

``` powershell
Unblock-File .\install-hqpa-windows.ps1
Unblock-File .\uninstall-hqpa-windows.ps1
```

4.  If the current PowerShell execution policy prevents running the
    scripts, temporarily allow script execution in the current session:

``` powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
```

This setting applies only to the current PowerShell session and does not
permanently change the system execution policy. It is not required when
the current policy already permits the scripts to run.

5.  Run the installer:

``` powershell
.\install-hqpa-windows.ps1
```

The installer automatically:

-   Extracts HQPA and installs it into `C:\HQPA`.
-   Downloads and configures WinSW.
-   Registers HQPA as a Windows Service.
-   Prompts for the Windows user account credentials and configures the
    service to run under that account (not LocalSystem).
-   Prompts for HQPA startup parameters.
-   Enables automatic startup and restart on failure.
-   Starts the service.

During first-time service installation, enter the Windows account
password when prompted by WinSW. A Windows Hello PIN is not the account
password.

### Startup Parameters

The installer prompts for:

-   HTTP Port (default: `7777`)
-   Jellyfin URI Mode (default: `local`)
-   HTTP Play Transport (default: `add`)
-   Roon Core Display Address (optional)
-   Roon Extension Gateway Address (optional; only for Roon Playing)

Parameters are stored in `C:\HQPA\hqpa.args` and preserved during
upgrades.

### Access HQPA

Open a browser and navigate to:

``` text
http://<Windows-IP>:7777
```

### Windows Service Management

``` powershell
# Check service status
Get-Service HQPlayerAssistant

# Start service
Start-Service HQPlayerAssistant

# Stop service
Stop-Service HQPlayerAssistant

# Restart service
Restart-Service HQPlayerAssistant
```

Service logs: `C:\HQPA\logs\`

### Upgrade

Download the new `hqpa-win-x64.zip`, place it beside the installer, and
run PowerShell as Administrator:

``` powershell
.\install-hqpa-windows.ps1
```

The installer stops the existing service, replaces the HQPA executable,
and restarts the service. Existing configuration, databases, playlists,
startup parameters, and service account settings are preserved.

### Uninstallation

Run PowerShell as Administrator:

``` powershell
.\uninstall-hqpa-windows.ps1
```

Choose one of the following:

1.  Remove the service and executable while preserving configuration and
    user data.
2.  Completely remove `C:\HQPA`, including all configuration and user
    data (requires confirmation).
3.  Cancel without making changes.

### Standalone Execution (Alternative)

HQPA can also run without Windows Service installation. Extract the ZIP
archive and execute:

``` powershell
.\hqpa-win-x64.exe
```

This mode is suitable for manual operation and testing. Do not run the
standalone executable simultaneously with the Windows Service using the
same HTTP port.

**Installation directory:** `C:\HQPA`\
**Service management:** WinSW / Windows Service Control Manager\
**Runtime:** Standalone executable. No Node.js installation required.

------------------------------------------------------------------------

## 5. Internationalization (i18n)

HQPA includes **English** (`en`) and **Simplified Chinese** (`zh-CN`). To switch languages, open HQPA settings, choose a language under **Language**, and save your changes.

### Add a custom language pack

You can add other languages without rebuilding HQPA. The following example adds German.

1. Open `http://<HQPA-IP>:7777/i18n/en.json` in a browser and save the English template as `de.json`. Use the address and port of your HQPA server.
2. Open the file in a text editor. Translate the text inside each string value. Keep the keys, nesting, and any placeholders unchanged.
3. Save the file as UTF-8. On the machine running HQPA, create an `i18n` folder beside the HQPA executable if needed. Copy `de.json` into that folder.
4. Refresh the HQPA page, open settings, select **German (Deutsch)** under **Language**, and save. No service restart is required.

| Platform | German language pack location |
| --- | --- |
| Linux x64 / ARM64 | `/opt/hqpa/i18n/de.json` |
| macOS ARM64 | `/opt/hqpa/i18n/de.json` |
| Windows x64 | `C:\HQPA\i18n\de.json` |

For a standalone installation, use the folder containing your executable as the base directory.

### German translation example

This excerpt shows how to translate the `common` section. Keep the other sections of the template.

```json
{
  "common": {
    "settings": "Einstellungen",
    "refresh": "Aktualisieren",
    "cancel": "Abbrechen",
    "save": "Speichern",
    "close": "Schließen",
    "language": "Sprache"
  }
}
```

### File names and validation

- Use a standard language tag followed by `.json`, such as `fr.json` (French), `ja.json` (Japanese), or `pt-BR.json` (Brazilian Portuguese).
- HQPA reserves `en.json` and `zh-CN.json` for the built-in languages. External files cannot override them.
- Use only JSON objects and string values. HQPA skips invalid files, including files with comments, trailing commas, arrays, numbers, booleans, or null values.

If the language does not appear, open `http://<HQPA-IP>:7777/api/i18n/languages`. This endpoint lists only valid external packs. If German is the only one installed, the response should be `["de"]`. If it is missing, check the location, filename, read permissions, and JSON syntax. On Windows, make sure the file was not saved as `de.json.txt`.

After upgrading HQPA, compare your translation with the latest English template to find new or changed entries.

------------------------------------------------------------------------

## Optional Roon Integration

HQPA can run independently without the Roon Extension Gateway. The Gateway is an optional, separately deployed component and is **only required if you want to use the dedicated Roon Playing functionality**.

**Roon Extension HQPA – Gateway** connects HQPA with Roon Core and provides the integration required for Roon Playing, including playback status, zone information, transport controls, queue management, browsing, and album artwork access. It runs as an independent service and communicates with HQPA through HTTP APIs and WebSocket connections.

- Gateway project and deployment packages: https://github.com/YTSamLee/roon-extension-hqpa
- Install and configure the Gateway separately by following the instructions in its repository.
- During HQPA installation, enter the **Roon Extension Gateway Address** only if you intend to use Roon Playing. This must be the Gateway host address and port, not the Roon Core address.
- If you do not use Roon Playing, you can leave the Gateway address unconfigured. All other HQPA features remain available without the Gateway.
