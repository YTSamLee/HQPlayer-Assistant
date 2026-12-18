# HQPlayer Assistant (HQPA)

**面向 HQPlayer 的 Web 控制与音乐管理平台。**

HQPlayer Assistant（HQPA）将本地音乐、HQPlayer Library、UPnP/DLNA、Jellyfin 和 Roon 整合到统一的 Web 界面，提供音乐浏览、播放控制、队列管理及实时音频监测功能。

> HQPA 目前处于 Beta 阶段，仍在持续开发中。

## 支持平台

| 平台 | 处理器架构 | 安装包 |
|---|---|---|
| Linux | x64 | `hqpa-linux-x64.tar.gz` |
| Linux | ARM64 | `hqpa-linux-arm64.tar.gz` |
| macOS | ARM64（Apple Silicon） | `hqpa-macos-arm64.tar.gz` |
| Windows | x64 | `hqpa-win-x64.zip` |

## 下载

请在本仓库对应的平台目录中，下载与操作系统及处理器架构匹配的安装包：

- `linux/` — Linux x64、ARM64 安装包及安装、卸载脚本
- `macos/` — macOS ARM64 安装包及安装、卸载脚本
- `windows/` — Windows x64 安装包及 PowerShell 安装、卸载脚本

请从同一平台目录下载所需安装包及对应的安装脚本。

详细安装步骤请参阅：

- [Installation Guide (English)](Installation-Guide.md)
- [安装指南（中文）](Installation-Guide-中文.md)

## 快速安装说明

1. 进入本仓库中对应的操作系统目录（`linux/`、`macos/` 或 `windows/`）。
2. 下载与操作系统及处理器架构对应的安装包。
3. 从同一目录下载安装和卸载脚本。
4. 按照安装指南中的平台专属步骤完成安装。

请勿混用不同版本的安装包和安装脚本。运行安装脚本前，请先阅读对应平台的安装指南。

## 主要功能

### 音乐来源

- **Local Files Explorer / Local Playlist Manager** — 浏览本地磁盘、目录及音乐文件，查看元数据，播放单曲或整个文件夹，并管理 M3U、M3U8 和 PLS 播放列表。
- **Local Music Library** — 基于 SQLite 本地音乐索引，浏览专辑、曲目及音乐元数据。
- **HQPlayer Library** — 浏览由 HQPlayer 管理的专辑、曲目和播放列表。
- **UPnP / DLNA** — 自动发现网络媒体服务器并浏览音乐库。
- **Jellyfin** — 浏览并播放 Jellyfin Media Server 中的音乐，支持 Local File 和 HTTP Stream 两种播放模式。

### Roon 集成（可选）

HQPA 通过一个可选、可独立部署的组件 **Roon Extension HQPA – Gateway** 提供专用的 **Roon Playing** 功能。

Gateway 负责连接 HQPA 与 Roon Core，为 Roon Playing 提供所需的集成能力，包括播放状态、Zone 信息、Transport 控制、队列管理、音乐浏览及专辑封面访问。

**Gateway 是可选组件，不是安装或运行 HQPA 主程序的必要条件。** 只有在需要使用 Roon Playing 功能时，才需要单独部署和配置 Gateway。即使不安装 Gateway，HQPA 的其他音乐来源、播放功能及音频监测功能仍可正常使用。

Gateway 作为独立服务运行，通过 HTTP API 和 WebSocket 与 HQPA 通信，不包含在上述 HQPA 平台安装包中。

Gateway 的安装与配置说明请参阅：[Roon Extension HQPA – Gateway 项目](https://github.com/YTSamLee/roon-extension-hqpa)。

### 播放与监测

- 当前曲目信息及专辑封面
- 播放控制与队列管理
- 播放来源识别
- HQPlayer 自动发现与连接管理
- Transport、CD 和 Audio 输入选择
- 实时 Spectrum（频谱）与 Spectrogram（声谱图）
- VU Meter 与 Peak Level 电平监测
- HQPlayer 状态监测

## 访问方式

HQPA 启动后，在浏览器中访问：

```text
http://<HQPA主机IP>:7777
```

默认 HTTP 端口为 `7777`。请将 `<HQPA主机IP>` 替换为运行 HQPA 的主机 IP 地址或主机名。

## 部署说明

- **Local Files Explorer / Local Music Library：** HQPA 与 HQPlayer 必须运行在同一台机器上，并且 HQPlayer 必须能够访问相关音乐文件。
- **HQPlayer Library：** HQPA 必须能够连接 HQPlayer；两者不要求运行在同一台机器上。
- **UPnP / DLNA：** 在网络连通的前提下，HQPA、HQPlayer 和 UPnP Media Server 可以分别运行在不同设备上。
- **Jellyfin Local 模式：** Jellyfin Server 与 HQPlayer 必须运行在同一台机器上，并且 HQPlayer 必须能够访问媒体文件路径。
- **Jellyfin HTTP Stream 模式：** 不要求共享本地媒体目录，但相关组件必须能够访问所需的 Jellyfin 和 HQPA HTTP 接口。
- **Roon Playing（可选）：** 如果需要使用 Roon Playing，请单独部署 [Roon Extension HQPA – Gateway](https://github.com/YTSamLee/roon-extension-hqpa)，并确保 HQPA 能够访问 Gateway。HQPA 配置时应填写 Gateway 地址，而不是 Roon Core 地址。不使用 Roon Playing 时，无需部署 Gateway。

详细部署要求、启动参数及配置示例，请参阅[安装指南](Installation-Guide-中文.md)。

## 仓库结构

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

各平台预编译安装包、安装与卸载脚本及相关文档均保存在本仓库中。

## 许可证

HQPlayer Assistant 及相关安装部署文件**仅限个人非商业用途**。商业使用必须事先取得版权所有者的书面授权。

英文许可证请参阅 [LICENSE.md](LICENSE.md)，中文版请参阅 [LICENSE-中文.md](LICENSE-中文.md)。

商业授权及其他许可事宜，请联系：**563422071@qq.com**。

---

**HQPlayer Assistant (HQPA)**  
Copyright © 2026 YTSam. All rights reserved.
