# HQPlayer Assistant (HQPA) — 平台安装指南

---

## 1. 平台：Linux x64

### 安装文件

- `hqpa-linux-x64.tar.gz`
- `install-hqpa-linux.sh`
- `uninstall-hqpa-linux.sh`

### 压缩包内容

- `hqpa-linux-x64`

### 安装步骤

1. 下载上述所有文件，并将它们放在同一目录。
2. 打开终端，执行：

```bash
chmod +x install-hqpa-linux.sh uninstall-hqpa-linux.sh
sudo ./install-hqpa-linux.sh
```

安装程序自动完成：

- 检测 Linux 系统架构。
- 将 HQPA 安装至 `/opt/hqpa`。
- 配置 systemd 服务，以执行 `sudo` 命令的原始用户身份运行，而不是以 root 身份运行。
- 提示配置启动参数。
- 启用开机自动启动及故障自动重启。

### 启动参数配置

安装程序将提示配置以下参数：

- HTTP 端口（默认：`7777`）
- Jellyfin URI 模式（默认：`local`）
- HTTP 播放传输模式（默认：`add`）
- Roon Core 显示地址（可选）
- Roon Extension Gateway 地址（可选；仅用于 Roon Playing）

启动参数由安装程序写入 `HQPA_ARGS` 环境变量配置项，保存在：

`/opt/hqpa/hqpa.env`

升级时，如果文件中已存在 `HQPA_ARGS`，安装程序会保留原有参数。

各参数的具体含义及可选值请参阅[第 5 节：启动参数说明](#5-启动参数说明)。

### 访问 HQPA

```text
http://<Linux-IP>:7777
```

将 `<Linux-IP>` 替换为运行 HQPA 的 Linux 主机 IP 地址。

### 服务管理

```bash
sudo systemctl status hqpa
sudo systemctl start hqpa
sudo systemctl stop hqpa
sudo systemctl restart hqpa
sudo journalctl -u hqpa -f
```

### 升级

下载新版 `hqpa-linux-x64.tar.gz`，将其放在安装脚本旁边，然后执行：

```bash
sudo ./install-hqpa-linux.sh
```

安装程序停止现有服务并替换 HQPA 可执行文件。原有配置、数据库、播放列表、启动参数及其他文件均予以保留。

### 卸载

执行：

```bash
sudo ./uninstall-hqpa-linux.sh
```

安装程序提供以下三种选择：

1. 删除服务及可执行文件，保留配置和用户数据。
2. 完全删除 `/opt/hqpa`，包括所有配置和用户数据（需要确认）。
3. 取消卸载，不进行任何修改。

---

## 2. 平台：Linux ARM64

### 安装文件

- `hqpa-linux-arm64.tar.gz`
- `install-hqpa-linux.sh`
- `uninstall-hqpa-linux.sh`

### 压缩包内容

- `hqpa-linux-arm64`

### 安装步骤

1. 下载上述所有文件，并将它们放在同一目录。
2. 打开终端，执行：

```bash
chmod +x install-hqpa-linux.sh uninstall-hqpa-linux.sh
sudo ./install-hqpa-linux.sh
```

安装程序自动检测 ARM64 架构，并选择对应的可执行文件。

安装、启动参数配置、服务管理、升级及卸载操作均与 Linux x64 相同。

**安装目录：** `/opt/hqpa`  
**服务管理：** systemd  
**运行方式：** 独立可执行文件，无需安装 Node.js。

---

## 3. 平台：macOS ARM64

### 安装文件

- `hqpa-macos-arm64.tar.gz`
- `install-hqpa-macos.sh`
- `uninstall-hqpa-macos.sh`

### 压缩包内容

- `hqpa-macos-arm64`

### 安装步骤

1. 下载上述所有文件，并将它们放在同一目录。
2. 打开终端（Terminal），执行：

```bash
chmod +x install-hqpa-macos.sh uninstall-hqpa-macos.sh
sudo ./install-hqpa-macos.sh
```

安装程序自动完成：

- 将 HQPA 安装至 `/opt/hqpa`。
- 配置系统级 LaunchDaemon（不是 LaunchAgent）。
- 服务以执行 `sudo` 命令的原始用户身份运行，而不是以 root 身份运行。
- 提示配置启动参数。
- 启用开机自动启动及故障自动重启。

### 启动参数配置

安装程序将提示配置以下参数：

- HTTP 端口（默认：`7777`）
- Jellyfin URI 模式（默认：`local`）
- HTTP 播放传输模式（默认：`add`）
- Roon Core 显示地址（可选）
- Roon Extension Gateway 地址（可选；仅用于 Roon Playing）

启动参数按每行一个参数的格式保存在：

`/opt/hqpa/hqpa.args`

LaunchDaemon 启动时由 `/opt/hqpa/hqpa-start.sh` 读取该文件。升级时会保留已有启动参数。

各参数的具体含义及可选值请参阅[第 5 节：启动参数说明](#5-启动参数说明)。

### 访问 HQPA

```text
http://<Mac-IP>:7777
```

将 `<Mac-IP>` 替换为运行 HQPA 的 Mac 主机 IP 地址。

### 服务管理

```bash
# 查看服务状态
sudo launchctl print system/com.hqpa.server

# 启动或重启服务
sudo launchctl kickstart -k system/com.hqpa.server

# 停止服务
sudo launchctl bootout system/com.hqpa.server
```

服务日志：

- `/opt/hqpa/logs/hqpa.log`
- `/opt/hqpa/logs/hqpa-error.log`

### 升级

下载新版 `hqpa-macos-arm64.tar.gz`，将其放在安装脚本旁边，然后执行：

```bash
sudo ./install-hqpa-macos.sh
```

安装程序停止现有 LaunchDaemon 并替换 HQPA 可执行文件。原有配置、数据库、播放列表、启动参数及其他文件均予以保留。

### 卸载

执行：

```bash
sudo ./uninstall-hqpa-macos.sh
```

安装程序提供以下三种选择：

1. 删除 LaunchDaemon 及可执行文件，保留配置和用户数据。
2. 完全删除 `/opt/hqpa`，包括所有配置和用户数据（需要确认）。
3. 取消卸载，不进行任何修改。

**安装目录：** `/opt/hqpa`  
**服务管理：** LaunchDaemon  
**运行方式：** 独立可执行文件，无需安装 Node.js。

---

## 4. 平台：Windows x64

### 安装文件

- `hqpa-win-x64.zip`
- `install-hqpa-windows.ps1`
- `uninstall-hqpa-windows.ps1`

### 压缩包内容

- `hqpa-win-x64.exe`

### 安装步骤

1. 下载上述三个文件，并将它们放在同一目录。
2. 以管理员身份打开 PowerShell，进入下载目录。
3. 如果 Windows 阻止执行下载的脚本，解除文件阻止：

```powershell
Unblock-File .\install-hqpa-windows.ps1
Unblock-File .\uninstall-hqpa-windows.ps1
```

4. 如果当前 PowerShell 执行策略不允许运行脚本，可以临时允许当前会话执行：

```powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
```

该设置仅对当前 PowerShell 会话有效，不会永久修改系统执行策略。如果当前执行策略已经允许运行脚本，则无需执行此步骤。

5. 运行安装程序：

```powershell
.\install-hqpa-windows.ps1
```

安装程序自动完成：

- 解压 HQPA 并安装至 `C:\HQPA`。
- 下载并配置 WinSW。
- 将 HQPA 注册为 Windows 服务。
- 首次安装服务时，通过 WinSW 提示配置 Windows 服务账户，使服务以指定账户运行，而不是以 LocalSystem 运行。
- 升级时保留现有服务注册和服务账户设置。
- 提示配置 HQPA 启动参数。
- 启用开机自动启动及故障自动重启。
- 启动服务。

首次安装 Windows 服务时，需要根据 WinSW 的提示输入 Windows 账户密码。

Windows Hello PIN 不能代替 Windows 账户密码。

### 启动参数配置

安装程序将提示配置以下参数：

- HTTP 端口（默认：`7777`）
- Jellyfin URI 模式（默认：`local`）
- HTTP 播放传输模式（默认：`add`）
- Roon Core 显示地址（可选）
- Roon Extension Gateway 地址（可选；仅用于 Roon Playing）

启动参数按每行一个参数的格式保存在：

`C:\HQPA\hqpa.args`

安装程序通过 WinSW 的服务配置将这些参数传递给 HQPA。升级时会保留已有启动参数及现有 Windows 服务账户设置。

各参数的具体含义及可选值请参阅[第 5 节：启动参数说明](#5-启动参数说明)。

### 访问 HQPA

打开浏览器，访问：

```text
http://<Windows-IP>:7777
```

将 `<Windows-IP>` 替换为运行 HQPA 的 Windows 主机 IP 地址。

### Windows 服务管理

```powershell
# 查看服务状态
Get-Service HQPlayerAssistant

# 启动服务
Start-Service HQPlayerAssistant

# 停止服务
Stop-Service HQPlayerAssistant

# 重启服务
Restart-Service HQPlayerAssistant
```

服务日志目录：

`C:\HQPA\logs\`

### 升级

下载新版 `hqpa-win-x64.zip`，将其放在安装脚本旁边，以管理员身份打开 PowerShell，执行：

```powershell
.\install-hqpa-windows.ps1
```

安装程序停止现有服务，替换 HQPA 可执行文件，然后重新启动服务。原有配置、数据库、播放列表、启动参数及服务账户设置均予以保留。

### 卸载

以管理员身份打开 PowerShell，执行：

```powershell
.\uninstall-hqpa-windows.ps1
```

安装程序提供以下三种选择：

1. 删除服务及可执行文件，保留配置和用户数据。
2. 完全删除 `C:\HQPA`，包括所有配置和用户数据（需要确认）。
3. 取消卸载，不进行任何修改。

### 独立运行（可选方式）

HQPA 也可以不安装 Windows 服务，直接运行。

解压 ZIP 压缩包，然后执行：

```powershell
.\hqpa-win-x64.exe
```

该方式适用于手动运行和测试。

**注意：** 不要同时运行独立可执行文件和 Windows 服务，并让它们使用相同的 HTTP 端口。

**安装目录：** `C:\HQPA`  
**服务管理：** WinSW / Windows 服务控制管理器  
**运行方式：** 独立可执行文件，无需安装 Node.js。

---

## 5. 启动参数说明

HQPA 支持通过命令行参数配置 HTTP 服务、Jellyfin、Roon 和 HTTP 播放列表提交方式。

所有参数均为可选项，未指定时使用默认值。

| 参数 | 默认值 | 说明 |
| --- | --- | --- |
| `--port` | `7777` | HQPA HTTP 服务监听端口 |
| `--jellyfin-uri` | `local` | Jellyfin 播放模式：`local` 或 `httpstream` |
| `--roon-address` | 空 | Roon Core HTTP 地址；未指定时自动发现 |
| `--roon-extension-address` | 空 | Roon Extension Gateway 地址 |
| `--http-playtransport` | `add` | HTTP 播放列表提交方式：`add` 或 `upload` |

### 5.1 HTTP 服务端口

```bash
--port=7777
```

指定 HQPA HTTP 服务监听端口，有效范围为 `1–65535`。

### 5.2 Jellyfin 播放模式

```bash
--jellyfin-uri=local
```

| 参数值 | 说明 |
| --- | --- |
| `local` | 本地文件播放 |
| `httpstream` | HTTP 流式播放 |

- `local`：HQPlayer 必须能够访问 Jellyfin 媒体库对应的本地文件路径。
- `httpstream`：HQPA 访问 Jellyfin API，HQPlayer 通过 HTTP 地址读取音频流，无需共享本地音乐目录。
- 对于经 HQPA 代理的 DSF / DFF 文件，HQPlayer 还必须能够访问 HQPA 的 HTTP 服务。

### 5.3 Roon Core 地址

```bash
--roon-address=192.168.200.250:9330
```

指定 Roon Core 的 HTTP 地址。未指定时使用自动发现机制。

### 5.4 Roon Extension Gateway 地址

```bash
--roon-extension-address=192.168.200.187:9333
```

指定 Roon Extension Gateway 地址。

只有使用 Roon Playing 功能时才需要配置。

注意：这里填写运行 Roon Extension Gateway 的主机 IP 地址，而不是 Roon Core 地址。

### 5.5 HTTP 播放列表提交方式

```bash
--http-playtransport=add
```

| 参数值 | 说明 |
| --- | --- |
| `add` | 通过 `PlaylistAdd` 逐曲添加 |
| `upload` | 通过 `PlaylistUpload` 批量提交 |

默认值：`add`。

此参数由 UPnP 和 Jellyfin HTTP 专辑、播放列表播放共用；Jellyfin 仅在 `httpstream` 模式下生效。

---

## 6. 启动示例

以下示例以 Linux x64 为例。其他平台请替换为对应的可执行文件名称。

### 6.1 基本启动

```bash
./hqpa-linux-x64
```

使用默认配置。

### 6.2 启用 Roon 集成

```bash
./hqpa-linux-x64 \
  --roon-extension-address=192.168.200.187:9333
```

### 6.3 启用 Jellyfin HTTP Stream

```bash
./hqpa-linux-x64 --jellyfin-uri=httpstream
```

### 6.4 完整配置示例

```bash
./hqpa-linux-x64 \
  --port=7777 \
  --jellyfin-uri=httpstream \
  --roon-address=192.168.200.250:9330 \
  --roon-extension-address=192.168.200.187:9333 \
  --http-playtransport=add
```

以上地址均为示例，请替换为实际部署环境中的地址。

---

## 7. 国际化（i18n）

HQPA 内置**英语**（`en`）和**简体中文**（`zh-CN`）。打开 HQPA 设置，在“语言”（Language）中选择所需语言并保存。

### 添加自定义语言包

你可以自行翻译界面，添加其他语言，无需重新编译 HQPA。下面以德语为例。

1. 在浏览器中打开 `http://<HQPA-IP>:7777/i18n/en.json`，将英文模板另存为 `de.json`。请将 `<HQPA-IP>` 和 `7777` 替换为 HQPA 服务器的实际 IP 地址和端口。
2. 用文本编辑器打开文件，只翻译字符串中的界面文字，保留键名、嵌套结构和占位符。
3. 以 UTF-8 编码保存文件。在运行 HQPA 的主机上，找到 HQPA 可执行文件所在目录。如果该目录下没有 `i18n` 文件夹，请先创建，再将 `de.json` 放入其中。
4. 刷新 HQPA 页面，打开设置，在“语言”中选择德语（Deutsch）并保存。无需重启服务。

| 平台 | 德语语言包路径 |
| --- | --- |
| Linux x64 / ARM64 | `/opt/hqpa/i18n/de.json` |
| macOS ARM64 | `/opt/hqpa/i18n/de.json` |
| Windows x64 | `C:\HQPA\i18n\de.json` |

如果采用独立运行方式，请以实际存放 HQPA 可执行文件的目录为准。

### 德语翻译示例

以下示例仅展示 `common` 部分的翻译。编辑时请保留模板中的其他部分。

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

### 文件命名与格式检查

- 使用标准语言代码作为文件名，扩展名为 `.json`。例如，法语用 `fr.json`，日语用 `ja.json`，巴西葡萄牙语用 `pt-BR.json`。
- `en.json` 和 `zh-CN.json` 为内置语言包保留，外部文件无法覆盖这两种语言。
- 语言包只允许使用 JSON 对象和字符串。HQPA 会跳过含有注释、尾随逗号、数组、数字、布尔值或 `null` 的无效语言包。

如果列表中没有新语言，请访问：

`http://<HQPA-IP>:7777/api/i18n/locales`

该接口返回当前可用的语言列表。如果没有看到 `de`，请检查文件位置、文件名、读取权限和 JSON 语法。Windows 用户还应确认实际文件名没有被保存为 `de.json.txt`。

升级 HQPA 后，建议对照最新的英文模板，补充新增条目并更新已有翻译。

---

## 8. Roon 集成（可选）

HQPA 主程序可以独立运行，不依赖 Roon Extension Gateway。Gateway 是一个可选、需要单独部署的组件，**只有在需要使用专用的 Roon Playing 功能时才必须安装**。

**Roon Extension HQPA – Gateway** 负责连接 HQPA 与 Roon Core，为 Roon Playing 提供播放状态、Zone 信息、Transport 控制、队列管理、音乐浏览及专辑封面访问等功能。Gateway 作为独立服务运行，通过 HTTP API 和 WebSocket 与 HQPA 通信。

- Gateway 项目及部署文件：https://github.com/YTSamLee/roon-extension-hqpa
- 请按照 Gateway 仓库中的说明单独安装和配置。
- 安装 HQPA 时，只有计划使用 Roon Playing 才需要填写 **Roon Extension Gateway Address**。这里应填写 Gateway 所在主机的 IP 地址和端口，而不是 Roon Core 地址。
- 如果不使用 Roon Playing，可以不配置 Gateway 地址。HQPA 的其他功能不受影响。

Gateway 默认端口为 `9333`：

- HTTP API：`http://<Gateway-IP>:9333`
- WebSocket：`ws://<Gateway-IP>:9333/ws/state`

HQPA 必须能够访问 Gateway 的 HTTP API 和 WebSocket。

---

## 9. 联系方式

Email: <563422071@qq.com>

---

**HQPlayer Assistant (HQPA)**

Web-based Control and Music Management Interface for HQPlayer.
