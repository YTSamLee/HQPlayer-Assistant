# HQPlayer Assistant（HQPA）多平台安装指南

**版本：1.2.261220**

------------------------------------------------------------------------

## 1. Linux x64

### 所需文件

-   `hqpa-linux-x64.tar.gz`
-   `install-hqpa-linux.sh`
-   `uninstall-hqpa-linux.sh`

### 压缩包内容

-   `hqpa-linux-x64`

### 安装

1. 下载上述三个文件，放在同一目录中。
2. 打开终端，进入该目录，执行以下命令。

``` bash
chmod +x install-hqpa-linux.sh uninstall-hqpa-linux.sh
sudo ./install-hqpa-linux.sh
```

安装脚本会自动完成以下操作。

- 检测 Linux 系统架构。
- 将 HQPA 安装到 `/opt/hqpa`。
- 配置 systemd 服务，以当前用户身份运行。
- 提示输入启动参数。
- 启用开机自启和故障自动重启。

### 启动参数

- HTTP 端口（默认 `7777`）
- Jellyfin URI 模式（默认 `local`）
- HTTP 播放传输方式（默认 `add`）
- Roon Core 显示地址（可选）
- Roon Extension Gateway 地址（可选，仅用于 Roon Playing）

启动参数保存在 `/opt/hqpa/hqpa.env`。

### 访问 HQPA

``` text
http://<Linux-IP>:7777
```

### 服务管理

``` bash
sudo systemctl status hqpa
sudo systemctl start hqpa
sudo systemctl stop hqpa
sudo systemctl restart hqpa
sudo journalctl -u hqpa -f
```

### 升级

下载新版 `hqpa-linux-x64.tar.gz`，与安装脚本放在同一目录，然后在该目录中执行以下命令。

``` bash
sudo ./install-hqpa-linux.sh
```

安装脚本会停止现有的 systemd 服务 并替换 HQPA 可执行文件。现有配置、数据库、播放列表、启动参数和其他文件均会保留。

### 卸载

``` bash
sudo ./uninstall-hqpa-linux.sh
```

根据提示选择一项操作。

1. 仅移除服务和可执行文件，保留配置和用户数据。
2. 完全删除 `/opt/hqpa` 及其中的所有配置和用户数据（需要确认）。
3. 取消，不做任何更改。

------------------------------------------------------------------------

## 2. Linux ARM64

### 所需文件

-   `hqpa-linux-arm64.tar.gz`
-   `install-hqpa-linux.sh`
-   `uninstall-hqpa-linux.sh`

### 压缩包内容

-   `hqpa-linux-arm64`

### 安装

1. 下载上述三个文件，放在同一目录中。
2. 打开终端，进入该目录，执行以下命令。

``` bash
chmod +x install-hqpa-linux.sh uninstall-hqpa-linux.sh
sudo ./install-hqpa-linux.sh
```

安装脚本会自动识别 ARM64 架构，并选择对应的可执行文件。

安装流程、启动参数配置、服务管理、升级和卸载步骤均与 Linux x64 相同，请参阅第 1 节。

**安装目录：** `/opt/hqpa`\
**服务管理：** systemd\
**运行环境：** 独立可执行文件，无需安装 Node.js。

------------------------------------------------------------------------

## 3. macOS ARM64

### 所需文件

-   `hqpa-macos-arm64.tar.gz`
-   `install-hqpa-macos.sh`
-   `uninstall-hqpa-macos.sh`

### 压缩包内容

-   `hqpa-macos-arm64`

### 安装

1. 下载上述三个文件，放在同一目录中。
2. 打开终端，进入该目录，执行以下命令。

``` bash
chmod +x install-hqpa-macos.sh uninstall-hqpa-macos.sh
sudo ./install-hqpa-macos.sh
```

安装脚本会自动完成以下操作。

- 将 HQPA 安装到 `/opt/hqpa`。
- 注册系统级 LaunchDaemon。
- 以执行 `sudo` 的原用户身份运行服务。
- 提示输入启动参数。
- 启用开机自启和故障自动重启。

### 启动参数

- HTTP 端口（默认 `7777`）
- Jellyfin URI 模式（默认 `local`）
- HTTP 播放传输方式（默认 `add`）
- Roon Core 显示地址（可选）
- Roon Extension Gateway 地址（可选，仅用于 Roon Playing）

启动参数保存在 `/opt/hqpa/hqpa.args`。

### 访问 HQPA

``` text
http://<Mac-IP>:7777
```

### 服务管理

``` bash
# 查看服务状态
sudo launchctl print system/com.hqpa.server

# 启动或重启服务
sudo launchctl kickstart -k system/com.hqpa.server

# 停止服务
sudo launchctl bootout system/com.hqpa.server
```

服务日志保存在以下文件中。

-   `/opt/hqpa/logs/hqpa.log`
-   `/opt/hqpa/logs/hqpa-error.log`

### 升级

下载新版 `hqpa-macos-arm64.tar.gz`，与安装脚本放在同一目录，然后在该目录中执行以下命令。

``` bash
sudo ./install-hqpa-macos.sh
```

安装脚本会停止现有的 LaunchDaemon 并替换 HQPA 可执行文件。现有配置、数据库、播放列表、启动参数和其他文件均会保留。

### 卸载

``` bash
sudo ./uninstall-hqpa-macos.sh
```

根据提示选择一项操作。

1. 仅移除 LaunchDaemon 和可执行文件，保留配置和用户数据。
2. 完全删除 `/opt/hqpa` 及其中的所有配置和用户数据（需要确认）。
3. 取消，不做任何更改。

**安装目录：** `/opt/hqpa`\
**服务管理：** LaunchDaemon\
**运行环境：** 独立可执行文件，无需安装 Node.js。

------------------------------------------------------------------------

## 4. Windows x64

### 所需文件

-   `hqpa-win-x64.zip`
-   `install-hqpa-windows.ps1`
-   `uninstall-hqpa-windows.ps1`

### 压缩包内容

-   `hqpa-win-x64.exe`

### 安装

1. 下载上述三个文件，放在同一目录中。
2. 以管理员身份打开 PowerShell，进入该目录。
3. 如果 Windows 阻止运行下载的脚本，执行以下命令解除阻止。

``` powershell
Unblock-File .\install-hqpa-windows.ps1
Unblock-File .\uninstall-hqpa-windows.ps1
```

4. 如果 PowerShell 执行策略仍然阻止运行脚本，可在当前会话中临时放宽限制。

``` powershell
Set-ExecutionPolicy -Scope Process Bypass -Force
```

此设置仅对当前 PowerShell 会话生效，不会永久更改系统执行策略。如果现有策略允许运行脚本，可跳过此步。

5. 运行安装脚本。

``` powershell
.\install-hqpa-windows.ps1
```

安装脚本会自动完成以下操作。

- 解压 HQPA 并安装到 `C:\HQPA`。
- 下载并配置 WinSW。
- 将 HQPA 注册为 Windows 服务。
- 提示输入 Windows 用户凭据，配置服务以该账户身份运行。
- 提示输入 HQPA 启动参数。
- 启用开机自启和故障自动重启。
- 启动服务。

首次安装服务时，如果 WinSW 提示输入密码，请使用 Windows 账户密码。Windows Hello PIN 无法代替账户密码。

### 启动参数

安装脚本会提示设置以下参数。

- HTTP 端口（默认 `7777`）
- Jellyfin URI 模式（默认 `local`）
- HTTP 播放传输方式（默认 `add`）
- Roon Core 显示地址（可选）
- Roon Extension Gateway 地址（可选，仅用于 Roon Playing）

启动参数保存在 `C:\HQPA\hqpa.args`，升级时会保留。

### 访问 HQPA

打开浏览器，访问以下地址。

``` text
http://<Windows-IP>:7777
```

### Windows 服务管理

``` powershell
# 查看服务状态
Get-Service HQPlayerAssistant

# 启动服务
Start-Service HQPlayerAssistant

# 停止服务
Stop-Service HQPlayerAssistant

# 重启服务
Restart-Service HQPlayerAssistant
```

服务日志目录为 `C:\HQPA\logs\`。

### 升级

下载新版 `hqpa-win-x64.zip`，与安装脚本放在同一目录。以管理员身份打开 PowerShell，进入该目录并执行以下命令。

``` powershell
.\install-hqpa-windows.ps1
```

安装脚本会停止现有服务，替换 HQPA 可执行文件，然后重新启动服务。现有配置、数据库、播放列表、启动参数和服务账户设置均会保留。

### 卸载

以管理员身份打开 PowerShell，进入脚本所在目录并执行以下命令。

``` powershell
.\uninstall-hqpa-windows.ps1
```

根据提示选择一项操作。

1. 仅移除服务和可执行文件，保留配置和用户数据。
2. 完全删除 `C:\HQPA` 及其中的所有配置和用户数据（需要确认）。
3. 取消，不做任何更改。

### 独立运行（可选）

HQPA 也可以直接运行，无需安装 Windows 服务。解压 ZIP 文件后，在解压目录中执行以下命令。

``` powershell
.\hqpa-win-x64.exe
```

此方式适合手动运行和测试。如果 Windows 服务已在运行，请避免使用同一 HTTP 端口启动独立程序。

**安装目录：** `C:\HQPA`\
**服务管理：** WinSW / Windows Service Control Manager\
**运行环境：** 独立可执行文件，无需安装 Node.js。

------------------------------------------------------------------------

## 5. 国际化（i18n）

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

如果列表中没有新语言，请访问 `http://<HQPA-IP>:7777/api/i18n/languages`。该接口仅列出有效的外部语言包。如果只添加了德语，预期返回 `["de"]`。如果没有看到 `de`，请检查文件位置、文件名、读取权限和 JSON 语法。Windows 用户还应确认实际文件名没有被保存为 `de.json.txt`。

升级 HQPA 后，建议对照最新的英文模板，补充新增条目并更新已有翻译。

------------------------------------------------------------------------

## Roon 集成（可选）

HQPA 可以独立运行。**只有使用专用的 Roon Playing 功能时，才需要单独部署 Roon Extension Gateway。**

**Roon Extension HQPA – Gateway** 连接 HQPA 与 Roon Core，提供播放状态、区域（Zone）信息、播放控制、队列管理、音乐浏览和专辑封面访问等功能。Gateway 作为独立服务运行，通过 HTTP API 和 WebSocket 与 HQPA 通信。

- [Roon Extension HQPA 项目及部署包](https://github.com/YTSamLee/roon-extension-hqpa)
- 请按照该仓库中的说明单独安装并配置 Gateway。
- 如需使用 Roon Playing，请在安装 HQPA 时填写 **Roon Extension Gateway Address**。填写运行 Gateway 的主机地址和 Gateway 端口，切勿误填 Roon Core 的服务端口。
- 如果不使用 Roon Playing，可将 Gateway 地址留空。HQPA 的其他功能均可正常使用。
