# HQPlayer Assistant (HQPA) — Installation Guide

---

## 1. Platform: Linux x64

### Installation Files

- `hqpa-linux-x64.tar.gz`
- `install-hqpa-linux.sh`
- `uninstall-hqpa-linux.sh`

### Archive Contents

- `hqpa-linux-x64`

### Installation

1. Download all the files listed above and place them in the same directory.
2. Open a terminal and run:

```bash
chmod +x install-hqpa-linux.sh uninstall-hqpa-linux.sh
sudo ./install-hqpa-linux.sh
```

The installer automatically:

- Detects the Linux system architecture.
- Installs HQPA to `/opt/hqpa`.
- Configures a systemd service to run under the original user who invoked `sudo`, not as root.
- Prompts for startup arguments.
- Enables automatic startup at boot and automatic restart on failure.

### Startup Argument Configuration

The installer prompts for the following settings:

- HTTP port (default: `7777`)
- Jellyfin URI mode (default: `local`)
- HTTP play transport mode (default: `add`)
- Roon Core display address (optional)
- Roon Extension Gateway address (optional; only required for Roon Playing)

The startup arguments are stored as the `HQPA_ARGS` setting in:

`/opt/hqpa/hqpa.env`

During an upgrade, if the file already contains an `HQPA_ARGS` entry, the installer preserves the existing arguments.

For details about each argument and its accepted values, see [Section 5: Startup Arguments](#5-startup-arguments).

### Accessing HQPA

```text
http://<Linux-IP>:7777
```

Replace `<Linux-IP>` with the IP address of the Linux host running HQPA.

### Service Management

```bash
sudo systemctl status hqpa
sudo systemctl start hqpa
sudo systemctl stop hqpa
sudo systemctl restart hqpa
sudo journalctl -u hqpa -f
```

### Upgrade

Download the new `hqpa-linux-x64.tar.gz` archive, place it beside the installer, and run:

```bash
sudo ./install-hqpa-linux.sh
```

The installer stops the existing service and replaces the HQPA executable. Existing configuration, databases, playlists, startup arguments, and other files are retained.

### Uninstallation

Run:

```bash
sudo ./uninstall-hqpa-linux.sh
```

The uninstaller provides three options:

1. Remove the service and executable while retaining configuration and user data.
2. Completely remove `/opt/hqpa`, including all configuration and user data (confirmation required).
3. Cancel the uninstallation without making changes.

---

## 2. Platform: Linux ARM64

### Installation Files

- `hqpa-linux-arm64.tar.gz`
- `install-hqpa-linux.sh`
- `uninstall-hqpa-linux.sh`

### Archive Contents

- `hqpa-linux-arm64`

### Installation

1. Download all the files listed above and place them in the same directory.
2. Open a terminal and run:

```bash
chmod +x install-hqpa-linux.sh uninstall-hqpa-linux.sh
sudo ./install-hqpa-linux.sh
```

The installer detects the ARM64 architecture and selects the corresponding executable automatically.

Installation, startup argument configuration, service management, upgrading, and uninstallation are the same as for Linux x64.

**Installation directory:** `/opt/hqpa`  
**Service management:** systemd  
**Runtime:** Standalone executable; Node.js is not required.

---

## 3. Platform: macOS ARM64

### Installation Files

- `hqpa-macos-arm64.tar.gz`
- `install-hqpa-macos.sh`
- `uninstall-hqpa-macos.sh`

### Archive Contents

- `hqpa-macos-arm64`

### Installation

1. Download all the files listed above and place them in the same directory.
2. Open Terminal and run:

```bash
chmod +x install-hqpa-macos.sh uninstall-hqpa-macos.sh
sudo ./install-hqpa-macos.sh
```

The installer automatically:

- Installs HQPA to `/opt/hqpa`.
- Configures a system-wide LaunchDaemon (not a LaunchAgent).
- Runs the service as the original user who invoked `sudo`, not as root.
- Prompts for startup arguments.
- Enables automatic startup at boot and automatic restart.

### Startup Argument Configuration

The installer prompts for the following settings:

- HTTP port (default: `7777`)
- Jellyfin URI mode (default: `local`)
- HTTP play transport mode (default: `add`)
- Roon Core display address (optional)
- Roon Extension Gateway address (optional; only required for Roon Playing)

Startup arguments are stored one argument per line in:

`/opt/hqpa/hqpa.args`

At launch, the LaunchDaemon runs `/opt/hqpa/hqpa-start.sh`, which reads this file and passes the arguments to HQPA.

During an upgrade, existing startup arguments are preserved.

For details about each argument and its accepted values, see [Section 5: Startup Arguments](#5-startup-arguments).

### Accessing HQPA

```text
http://<Mac-IP>:7777
```

Replace `<Mac-IP>` with the IP address of the Mac running HQPA.

### Service Management

```bash
# Check service status
sudo launchctl print system/com.hqpa.server

# Start or restart the service
sudo launchctl kickstart -k system/com.hqpa.server

# Stop the service
sudo launchctl bootout system/com.hqpa.server
```

Service logs:

- `/opt/hqpa/logs/hqpa.log`
- `/opt/hqpa/logs/hqpa-error.log`

### Upgrade

Download the new `hqpa-macos-arm64.tar.gz` archive, place it beside the installer, and run:

```bash
sudo ./install-hqpa-macos.sh
```

The installer stops the existing LaunchDaemon and replaces the HQPA executable. Existing configuration, databases, playlists, startup arguments, and other files are retained.

### Uninstallation

Run:

```bash
sudo ./uninstall-hqpa-macos.sh
```

The uninstaller provides three options:

1. Remove the LaunchDaemon and executable while retaining configuration and user data.
2. Completely remove `/opt/hqpa`, including all configuration and user data (confirmation required).
3. Cancel the uninstallation without making changes.

**Installation directory:** `/opt/hqpa`  
**Service management:** LaunchDaemon  
**Runtime:** Standalone executable; Node.js is not required.

---

## 4. Platform: Windows x64

### Installation Files

- `hqpa-win-x64.zip`
- `install-hqpa-windows.ps1`
- `uninstall-hqpa-windows.ps1`

### Archive Contents

- `hqpa-win-x64.exe`

### Installation

1. Download all three files listed above and place them in the same directory.
2. Open PowerShell as Administrator and navigate to the download directory.
3. If Windows blocks the downloaded scripts, unblock them:

```powershell
Unblock-File .\install-hqpa-windows.ps1
Unblock-File .\uninstall-hqpa-windows.ps1
```

4. If the current PowerShell execution policy does not allow scripts to run, temporarily allow script execution in the current session:

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
```

This setting applies only to the current PowerShell session and does not permanently change the system execution policy. Skip this step if the current policy already allows the scripts to run.

5. Run the installer:

```powershell
.\install-hqpa-windows.ps1
```

The installer automatically:

- Extracts HQPA and installs it to `C:\HQPA`.
- Downloads and configures WinSW.
- Registers HQPA as a Windows service.
- Prompts for the Windows account credentials and configures the service to run under that account, not as LocalSystem.
- Prompts for HQPA startup arguments.
- Enables automatic startup at boot and automatic restart on failure.
- Starts the service.

During the first-time service installation, WinSW prompts for the Windows account name and password.

A Windows Hello PIN cannot be used in place of the Windows account password.

### Startup Argument Configuration

The installer prompts for the following settings:

- HTTP port (default: `7777`)
- Jellyfin URI mode (default: `local`)
- HTTP play transport mode (default: `add`)
- Roon Core display address (optional)
- Roon Extension Gateway address (optional; only required for Roon Playing)

Startup arguments are stored one argument per line in:

`C:\HQPA\hqpa.args`

The installer passes these arguments to HQPA through the WinSW service configuration. During an upgrade, existing startup arguments and the current Windows service account configuration are preserved.

For details about each argument and its accepted values, see [Section 5: Startup Arguments](#5-startup-arguments).

### Accessing HQPA

Open a browser and visit:

```text
http://<Windows-IP>:7777
```

Replace `<Windows-IP>` with the IP address of the Windows host running HQPA.

### Windows Service Management

```powershell
# Check service status
Get-Service HQPlayerAssistant

# Start the service
Start-Service HQPlayerAssistant

# Stop the service
Stop-Service HQPlayerAssistant

# Restart the service
Restart-Service HQPlayerAssistant
```

Service log directory:

`C:\HQPA\logs\`

### Upgrade

Download the new `hqpa-win-x64.zip` archive, place it beside the installer, open PowerShell as Administrator, and run:

```powershell
.\install-hqpa-windows.ps1
```

The installer stops the existing service, replaces the HQPA executable, and starts the service again. Existing configuration, databases, playlists, startup arguments, and service account settings are retained.

### Uninstallation

Open PowerShell as Administrator and run:

```powershell
.\uninstall-hqpa-windows.ps1
```

The uninstaller provides three options:

1. Remove the service and executable while retaining configuration and user data.
2. Completely remove `C:\HQPA`, including all configuration and user data (confirmation required).
3. Cancel the uninstallation without making changes.

### Standalone Execution (Optional)

HQPA can also be run directly without installing it as a Windows service.

Extract the ZIP archive and run:

```powershell
.\hqpa-win-x64.exe
```

This method is suitable for manual operation and testing.

**Note:** Do not run the standalone executable and the Windows service simultaneously on the same HTTP port.

**Installation directory:** `C:\HQPA`  
**Service management:** WinSW / Windows Service Control Manager  
**Runtime:** Standalone executable; Node.js is not required.

---

## 5. Startup Arguments

HQPA supports command-line arguments for configuring the HTTP service, Jellyfin, Roon, and HTTP playlist submission.

All arguments are optional. The defaults are used when an argument is not specified.

| Argument | Default | Description |
| --- | --- | --- |
| `--port` | `7777` | HTTP listening port for HQPA |
| `--jellyfin-uri` | `local` | Jellyfin playback mode: `local` or `httpstream` |
| `--roon-address` | Not set | Roon Core HTTP address; automatic discovery is used when omitted |
| `--roon-extension-address` | Not set | Roon Extension Gateway address |
| `--http-playtransport` | `add` | HTTP playlist submission method: `add` or `upload` |

### 5.1 HTTP Service Port

```bash
--port=7777
```

Specifies the HTTP listening port used by HQPA. Valid values are `1–65535`.

### 5.2 Jellyfin Playback Mode

```bash
--jellyfin-uri=local
```

| Value | Description |
| --- | --- |
| `local` | Local file playback |
| `httpstream` | HTTP streaming playback |

- `local`: HQPlayer must be able to access the local file paths used by the Jellyfin media library.
- `httpstream`: HQPA accesses the Jellyfin API, and HQPlayer reads the audio stream over HTTP. The local music directories do not need to be shared.
- For DSF / DFF files proxied by HQPA, HQPlayer must also be able to access the HQPA HTTP service.

### 5.3 Roon Core Address

```bash
--roon-address=192.168.200.250:9330
```

Specifies the Roon Core HTTP address. If omitted, HQPA uses automatic discovery.

### 5.4 Roon Extension Gateway Address

```bash
--roon-extension-address=192.168.200.187:9333
```

Specifies the Roon Extension Gateway address.

This parameter is required only when using the Roon Playing feature.

**Note:** Enter the IP address and port of the host running the Gateway, not the Roon Core address.

### 5.5 HTTP Playlist Submission Method

```bash
--http-playtransport=add
```

| Value | Description |
| --- | --- |
| `add` | Adds tracks individually using `PlaylistAdd` |
| `upload` | Submits the playlist in a batch using `PlaylistUpload` |

Default: `add`.

This setting is shared by UPnP and Jellyfin HTTP album and playlist playback. For Jellyfin, it applies only when `httpstream` mode is enabled.

---

## 6. Startup Examples

The examples below use the Linux x64 executable. Replace the executable name with the one for your platform when using another operating system.

### 6.1 Basic Startup

```bash
./hqpa-linux-x64
```

Starts HQPA with the default settings.

### 6.2 Enable Roon Integration

```bash
./hqpa-linux-x64 \
  --roon-extension-address=192.168.200.187:9333
```

### 6.3 Enable Jellyfin HTTP Stream

```bash
./hqpa-linux-x64 --jellyfin-uri=httpstream
```

### 6.4 Full Configuration Example

```bash
./hqpa-linux-x64 \
  --port=7777 \
  --jellyfin-uri=httpstream \
  --roon-address=192.168.200.250:9330 \
  --roon-extension-address=192.168.200.187:9333 \
  --http-playtransport=add
```

The addresses above are examples. Replace them with the addresses used in your environment.

---

## 7. Internationalization (i18n)

HQPA includes **English** (`en`) and **Simplified Chinese** (`zh-CN`). Open HQPA Settings, select the desired language under **Language**, and save the setting.

### Adding a Custom Language Pack

You can translate the interface and add another language without recompiling HQPA. The following example uses German.

1. Open `http://<HQPA-IP>:7777/i18n/en.json` in a browser and save the English template as `de.json`. Replace `<HQPA-IP>` and `7777` with the actual IP address and port of your HQPA server.
2. Open the file in a text editor. Translate only the interface strings. Keep the keys, nested structure, and placeholders unchanged.
3. Save the file using UTF-8 encoding. On the host running HQPA, locate the directory containing the HQPA executable. If there is no `i18n` directory there, create one and place `de.json` inside it.
4. Refresh the HQPA page, open Settings, select **German (Deutsch)** under **Language**, and save. A service restart is not required.

| Platform | German language pack path |
| --- | --- |
| Linux x64 / ARM64 | `/opt/hqpa/i18n/de.json` |
| macOS ARM64 | `/opt/hqpa/i18n/de.json` |
| Windows x64 | `C:\HQPA\i18n\de.json` |

For standalone execution, use the directory containing the HQPA executable.

### German Translation Example

The following example shows only the `common` section. Keep all other sections from the original template when editing the complete file.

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

### File Naming and Format Validation

- Use standard language codes as file names with the `.json` extension. For example, French uses `fr.json`, Japanese uses `ja.json`, and Brazilian Portuguese uses `pt-BR.json`.
- `en.json` and `zh-CN.json` are reserved for the built-in language packs. External files cannot override them.
- Language packs may contain only JSON objects and strings. HQPA skips invalid language packs containing comments, trailing commas, arrays, numbers, booleans, or `null`.

If the new language does not appear in the language list, visit:

`http://<HQPA-IP>:7777/api/i18n/locales`

This endpoint returns the currently available language list. If `de` is missing, check the file location, file name, read permissions, and JSON syntax. On Windows, also make sure the file has not been saved as `de.json.txt`.

After upgrading HQPA, compare your language pack with the latest English template and add or update translations for any changed entries.

---

## 8. Roon Integration (Optional)

The HQPA main application can run independently and does not require the Roon Extension Gateway. The Gateway is an optional, separately deployed component. **It is required only if you want to use the dedicated Roon Playing feature.**

**Roon Extension HQPA – Gateway** connects HQPA to Roon Core and provides playback status, Zone information, Transport control, queue management, music browsing, and album cover access for Roon Playing. The Gateway runs as a separate service and communicates with HQPA through an HTTP API and WebSocket.

- Gateway project and deployment files: https://github.com/YTSamLee/roon-extension-hqpa
- Follow the instructions in the Gateway repository to install and configure it separately.
- When installing HQPA, enter the **Roon Extension Gateway Address** only if you plan to use Roon Playing. Enter the IP address and port of the host running the Gateway, not the Roon Core address.
- If you do not use Roon Playing, you can leave the Gateway address empty. Other HQPA features are not affected.

The Gateway uses port `9333` by default:

- HTTP API: `http://<Gateway-IP>:9333`
- WebSocket: `ws://<Gateway-IP>:9333/ws/state`

HQPA must be able to access both the Gateway HTTP API and WebSocket.

---

## 9. Contact

Email: <563422071@qq.com>

---

**HQPlayer Assistant (HQPA)**

Web-based Control and Music Management Interface for HQPlayer.
