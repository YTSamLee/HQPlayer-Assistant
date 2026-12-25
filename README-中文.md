# HQPlayer Assistant (HQPA)

[English](README.md) · 简体中文

**面向 HQPlayer 的 Web 控制与音乐管理平台。**

HQPlayer Assistant（HQPA）将本地音乐、HQPlayer Library、UPnP/DLNA、Jellyfin 和 Roon 整合到统一的 Web 界面，提供音乐浏览、播放控制、队列管理及实时音频监测功能。

> 当前版本：`1.4.261225`

## 支持平台

| 平台 | 处理器架构 | 安装包 |
|---|---|---|
| Linux | x64 | [hqpa-linux-x64.tar.gz](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/hqpa-linux-x64.tar.gz) |
| Linux | ARM64 | [hqpa-linux-arm64.tar.gz](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/hqpa-linux-arm64.tar.gz) |
| macOS | ARM64（Apple Silicon） | [hqpa-macos-arm64.tar.gz](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/hqpa-macos-arm64.tar.gz) |
| Windows | x64 | [hqpa-win-x64.zip](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/hqpa-win-x64.zip) |

## 下载与快速安装

[最新正式版](https://github.com/YTSamLee/HQPlayer-Assistant/releases/latest) · [v1.4.261225 发布页](https://github.com/YTSamLee/HQPlayer-Assistant/releases/tag/v1.4.261225) · [更新日志](CHANGELOG.md)

1. 从上表下载与操作系统和处理器架构匹配的安装包。各平台均可独立运行，无需安装 Node.js。
2. 从下表下载同一平台的安装和卸载脚本，将三个文件放在同一目录。Linux x64 和 ARM64 共用一套脚本。
3. 按照[中文安装指南](Installation-Guide-中文.md)完成安装。安装包和脚本应来自同一版本。

| 平台 | 安装脚本 | 卸载脚本 |
|---|---|---|
| Linux | [install-hqpa-linux.sh](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/install-hqpa-linux.sh) | [uninstall-hqpa-linux.sh](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/uninstall-hqpa-linux.sh) |
| macOS | [install-hqpa-macos.sh](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/install-hqpa-macos.sh) | [uninstall-hqpa-macos.sh](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/uninstall-hqpa-macos.sh) |
| Windows | [install-hqpa-windows.ps1](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/install-hqpa-windows.ps1) | [uninstall-hqpa-windows.ps1](https://github.com/YTSamLee/HQPlayer-Assistant/releases/download/v1.4.261225/uninstall-hqpa-windows.ps1) |

详细启动参数、默认值及配置示例，请参阅[中文安装指南](Installation-Guide-中文.md)。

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

### 国际化（i18n）

HQPA 内置英语和简体中文，可在设置中的“语言”选项切换。

如需添加其他语言，可下载英文模板（`http://<HQPA主机IP>:7777/i18n/en.json`），翻译文本并保留键名和占位符。例如，将德语翻译保存为 `de.json`，放入 HQPA 可执行文件所在目录下的 `i18n` 文件夹。刷新页面后即可选择新语言。详见[安装指南第 7 节](Installation-Guide-中文.md#7-国际化i18n)。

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
- **Jellyfin HTTP Stream 模式：** 不要求共享本地媒体目录。HQPA 必须能够访问 Jellyfin API，HQPlayer 必须能够访问 HTTP 音频地址。对于经 HQPA 代理的 DSF / DFF 文件，HQPlayer 还必须能够访问 HQPA 的 HTTP 服务。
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
Copyright © 2026-2027 YTSam. All rights reserved.
