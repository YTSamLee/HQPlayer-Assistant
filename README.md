# HQPlayer Assistant (HQPA)

**A web-based control and music management platform for HQPlayer.**

HQPlayer Assistant (HQPA) brings local music, HQPlayer Library, UPnP/DLNA, Jellyfin, and Roon together in one web interface. It provides music browsing, playback control, queue management, and real-time audio monitoring.

> HQPA is currently in Beta and remains under active development.

## Supported Platforms

| Platform | Architecture | Package |
|---|---|---|
| Linux | x64 | `hqpa-linux-x64.tar.gz` |
| Linux | ARM64 | `hqpa-linux-arm64.tar.gz` |
| macOS | ARM64 (Apple Silicon) | `hqpa-macos-arm64.tar.gz` |
| Windows | x64 | `hqpa-win-x64.zip` |

## Download

Download the package for your operating system and architecture from the **Releases** section of this GitHub repository.

Each platform's installation scripts are available in the corresponding directory:

- `linux/` — Linux installation and uninstallation scripts
- `macos/` — macOS installation and uninstallation scripts
- `windows/` — Windows PowerShell installation and uninstallation scripts

For detailed procedures, see:

- [Installation Guide (English)](Installation-Guide.md)
- [安装指南（中文）](Installation-Guide-中文.md)

## Installation at a Glance

1. Open **Releases** and select the version you want to install.
2. Download the package matching your operating system and architecture.
3. Download the corresponding installation script from this repository.
4. Follow the platform-specific instructions in the installation guide.

Do not mix packages and installation scripts from different releases. Review the installation guide before running a script.

## Features

### Music Sources

- **Local Files Explorer / Local Playlist Manager** — Browse local drives and folders, inspect metadata, play tracks or folders, and manage M3U, M3U8, and PLS playlists.
- **Local Music Library** — Browse locally indexed albums, tracks, and metadata using an SQLite-based library.
- **HQPlayer Library** — Browse albums, tracks, and playlists managed by HQPlayer.
- **UPnP / DLNA** — Discover network media servers and browse their music libraries.
- **Jellyfin** — Browse and play music from a Jellyfin Media Server, using Local File or HTTP Stream playback modes.

### Roon Integration

The dedicated **Roon Playing** page connects to Roon Core through the independently deployable Roon Extension Gateway. It provides playback status, playback controls, and queue management.

The Roon Extension Gateway is a separate component and is not included in the HQPA platform packages listed above. See the installation guide and the Gateway's own distribution instructions for deployment details.

### Playback and Monitoring

- Current track information and album artwork
- Playback controls and queue management
- Playback source identification
- HQPlayer discovery and connection management
- Transport, CD, and Audio input selection
- Real-time Spectrum and Spectrogram
- VU Meter and Peak Level monitoring
- HQPlayer status monitoring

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
- **Jellyfin HTTP Stream mode:** Shared local media paths are not required, but the required Jellyfin and HQPA HTTP endpoints must be reachable by the relevant components.
- **Roon Playing:** The Roon Extension Gateway must be running and reachable from HQPA. Configure HQPA with the Gateway's address, not the Roon Core address.

For detailed requirements, startup parameters, and configuration examples, refer to the [Installation Guide](Installation-Guide.md).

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

Large platform packages are distributed through GitHub Releases. The repository contains installation scripts and documentation.

## License

HQPlayer Assistant and its related installation and deployment files are provided for **personal, non-commercial use only**. Commercial use requires prior written permission from the copyright holder.

See [LICENSE.md](LICENSE.md) for the English license and [LICENSE-中文.md](LICENSE-中文.md) for the Chinese version.

For commercial licensing and other permissions, contact: **563422071@qq.com**.

---

**HQPlayer Assistant (HQPA)**  
Copyright © 2026 YTSam. All rights reserved.
