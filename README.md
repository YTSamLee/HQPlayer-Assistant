# HQPlayer Assistant (HQPA)

English · [简体中文](README-中文.md)

**A web-based control and music management platform for HQPlayer.**

HQPlayer Assistant (HQPA) brings local music, HQPlayer Library, UPnP/DLNA, Jellyfin, and Roon together in one web interface. It provides music browsing, playback control, queue management, and real-time audio monitoring.

> Current version: `1.3.261222`

## Supported Platforms

| Platform | Architecture | Package |
|---|---|---|
| Linux | x64 | [hqpa-linux-x64.tar.gz](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/hqpa-linux-x64.tar.gz) |
| Linux | ARM64 | [hqpa-linux-arm64.tar.gz](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/hqpa-linux-arm64.tar.gz) |
| macOS | ARM64 (Apple Silicon) | [hqpa-macos-arm64.tar.gz](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/hqpa-macos-arm64.tar.gz) |
| Windows | x64 | [hqpa-win-x64.zip](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/hqpa-win-x64.zip) |

## Download and Quick Start

[Latest release](https://github.com/YTSamLee/HQPlayer-Assistant/releases/latest) · [Release v1.3.261222](https://github.com/YTSamLee/HQPlayer-Assistant/releases/tag/v1.3.261222) · [Changelog](CHANGELOG.md)

1. Download the package for your operating system and architecture from the table above. All packages run without Node.js.
2. Download both scripts for your platform below and keep all three files in the same directory. Linux x64 and ARM64 share the same scripts.
3. Follow the [Installation Guide](Installation-Guide.md). Use the package and scripts from the same release.

| Platform | Install | Uninstall |
|---|---|---|
| Linux | [install-hqpa-linux.sh](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/install-hqpa-linux.sh) | [uninstall-hqpa-linux.sh](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/uninstall-hqpa-linux.sh) |
| macOS | [install-hqpa-macos.sh](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/install-hqpa-macos.sh) | [uninstall-hqpa-macos.sh](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/uninstall-hqpa-macos.sh) |
| Windows | [install-hqpa-windows.ps1](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/install-hqpa-windows.ps1) | [uninstall-hqpa-windows.ps1](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.3.261222/uninstall-hqpa-windows.ps1) |

For startup arguments, default values, and configuration examples, see the [Installation Guide](Installation-Guide.md).

## Features

### Music Sources

- **Local Files Explorer / Local Playlist Manager** — Browse local drives and folders, inspect metadata, play tracks or folders, and manage M3U, M3U8, and PLS playlists.
- **Local Music Library** — Browse locally indexed albums, tracks, and metadata using an SQLite-based library.
- **HQPlayer Library** — Browse albums, tracks, and playlists managed by HQPlayer.
- **UPnP / DLNA** — Discover network media servers and browse their music libraries.
- **Jellyfin** — Browse and play music from a Jellyfin Media Server, using Local File or HTTP Stream playback modes.

### Roon Integration (Optional)

HQPA provides a dedicated **Roon Playing** page through an optional, independently deployable component: **Roon Extension HQPA – Gateway**.

The Gateway connects HQPA with Roon Core and provides the integration required for Roon Playing, including playback status, zone information, transport controls, queue management, browsing, and album artwork access.

**The Gateway is optional and is not required to install or run the main HQPA application.** Install and configure it only if you want to use the Roon Playing functionality. HQPA's other music sources, playback features, and monitoring functions can be used without the Gateway.

The Gateway runs as an independent service and communicates with HQPA through HTTP APIs and WebSocket connections. It is not included in the HQPA platform packages listed above.

For Gateway installation and configuration, see the [Roon Extension HQPA – Gateway repository](https://github.com/YTSamLee/roon-extension-hqpa).

### Playback and Monitoring

- Current track information and album artwork
- Playback controls and queue management
- Playback source identification
- HQPlayer discovery and connection management
- Transport, CD, and Audio input selection
- Real-time Spectrum and Spectrogram
- VU Meter and Peak Level monitoring
- HQPlayer status monitoring

### Internationalization (i18n)

HQPA includes English and Simplified Chinese. Choose your preferred language under **Language** in settings.

To add another language, download the English template from `http://<HQPA-host-IP>:7777/i18n/en.json` and translate the text while preserving keys and placeholders. For German, save the file as `de.json` in the `i18n` folder beside the HQPA executable. Refresh the page to select the new language. See [Section 7 of the Installation Guide](Installation-Guide.md#7-internationalization-i18n).

## Access

After HQPA starts, open the following address in a web browser:

```text
http://<HQPA-host-IP>:7777
```

The default HTTP port is `7777`. Replace `<HQPA-host-IP>` with the IP address or hostname of the machine running HQPA.

## Deployment Notes

- **Local Files Explorer / Local Music Library:** HQPA and HQPlayer must run on the same machine, and HQPlayer must be able to access the music files.
- **HQPlayer Library:** HQPA must be able to connect to HQPlayer; they do not need to run on the same machine.
- **UPnP / DLNA:** HQPA, HQPlayer, and the UPnP Media Server may run on separate devices, provided network connectivity is available.
- **Jellyfin Local mode:** Jellyfin Server and HQPlayer must run on the same machine, and HQPlayer must be able to access the media paths.
- **Jellyfin HTTP Stream mode:** Shared local media paths are not required. HQPA must be able to access the Jellyfin API, and HQPlayer must be able to access the HTTP audio URL. For DSF / DFF files proxied by HQPA, HQPlayer must also be able to access the HQPA HTTP service.
- **Roon Playing (optional):** If you want to use Roon Playing, deploy the [Roon Extension HQPA – Gateway](https://github.com/YTSamLee/roon-extension-hqpa) and make sure it is reachable from HQPA. Configure HQPA with the Gateway's address, not the Roon Core address. The Gateway is not required for other HQPA features.

For detailed deployment requirements, startup arguments, and configuration examples, refer to the [Installation Guide](Installation-Guide.md).

## Repository Structure

```text
HQPlayer-Assistant/
├── README.md
├── README-中文.md
├── CHANGELOG.md
├── LICENSE.md
├── LICENSE-中文.md
├── Installation-Guide.md
├── Installation-Guide-中文.md
├── linux/
├── macos/
└── windows/
```

Prebuilt platform packages, installation and uninstallation scripts, and documentation are stored in this repository.

## License

HQPlayer Assistant and its related installation and deployment files are provided for **personal, non-commercial use only**. Commercial use requires prior written permission from the copyright holder.

See [LICENSE.md](LICENSE.md) for the English license and [LICENSE-中文.md](LICENSE-中文.md) for the Chinese version.

For commercial licensing and other permissions, contact: **563422071@qq.com**.

---

**HQPlayer Assistant (HQPA)**  
Copyright © 2026-2027 YTSam. All rights reserved.
