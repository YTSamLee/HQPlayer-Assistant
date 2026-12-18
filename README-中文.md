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

在本 GitHub 仓库的 **Releases** 页面中，选择所需版本，并下载与操作系统及处理器架构对应的安装包。

各平台的安装和卸载脚本位于对应目录：

- `linux/` — Linux 安装与卸载脚本
- `macos/` — macOS 安装与卸载脚本
- `windows/` — Windows PowerShell 安装与卸载脚本

详细安装步骤请参阅：

- [Installation Guide (English)](Installation-Guide.md)
- [安装指南（中文）](Installation-Guide-中文.md)

## 快速安装说明

1. 进入仓库的 **Releases** 页面，选择需要安装的版本。
2. 下载与操作系统及处理器架构对应的安装包。
3. 从本仓库下载对应平台的安装脚本。
4. 按照安装指南中的平台专属步骤完成安装。

请勿混用不同版本的安装包和安装脚本。运行安装脚本前，请先阅读对应平台的安装指南。

## 主要功能

### 音乐来源

- **Local Files Explorer / Local Playlist Manager** — 浏览本地磁盘、目录及音乐文件，查看元数据，播放单曲或整个文件夹，并管理 M3U、M3U8 和 PLS 播放列表。
- **Local Music Library** — 基于 SQLite 本地音乐索引，浏览专辑、曲目及音乐元数据。
- **HQPlayer Library** — 浏览由 HQPlayer 管理的专辑、曲目和播放列表。
- **UPnP / DLNA** — 自动发现网络媒体服务器并浏览音乐库。
- **Jellyfin** — 浏览并播放 Jellyfin Media Server 中的音乐，支持 Local File 和 HTTP Stream 两种播放模式。

### Roon 集成

专用的 **Roon Playing** 页面通过可独立部署的 Roon Extension Gateway 连接 Roon Core，提供播放状态、播放控制和队列管理功能。

Roon Extension Gateway 是独立组件，不包含在上述 HQPA 平台安装包中。其部署方式请参阅安装指南及 Gateway 自身的发布说明。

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
- **Roon Playing：** 必须运行 Roon Extension Gateway，并确保 HQPA 能够访问 Gateway。HQPA 配置时应填写 Gateway 地址，而不是 Roon Core 地址。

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

较大的平台安装包通过 GitHub Releases 发布。仓库主要保存安装脚本和相关文档。

## 许可证

HQPlayer Assistant 及相关安装部署文件**仅限个人非商业用途**。商业使用必须事先取得版权所有者的书面授权。

英文许可证请参阅 [LICENSE.md](LICENSE.md)，中文版请参阅 [LICENSE-中文.md](LICENSE-中文.md)。

商业授权及其他许可事宜，请联系：**563422071@qq.com**。

---

**HQPlayer Assistant (HQPA)**  
Copyright © 2026 YTSam. All rights reserved.
