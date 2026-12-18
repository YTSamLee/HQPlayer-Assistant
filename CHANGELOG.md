
# Changelog

## 2026-12-15

### Fixed - WebSocket Connection and BFCache Recovery

#### 问题描述

HQPA 页面通过浏览器 Back / Forward 导航时，部分页面进入 Back-Forward
Cache（BFCache）后，浏览器会终止已有的 WebSocket 连接。

可能出现以下问题：

-   浏览器提示 `Page entered Back-Forward Cache`。
-   HQPlayer Status WebSocket（`/ws/status`）连接被终止。
-   从 BFCache 返回后，PlayBar 状态订阅未能正常恢复。
-   Local Library 扫描状态轮询在页面恢复后无法继续。

#### 修改文件

-   `public/js/websocket/status-bus.js`
-   `public/local-library-albums.js`
-   `public/locallibrary.js`

#### 修改内容

-   `status-bus.js`
    -   新增统一的 Page Lifecycle 管理。
    -   页面触发 `pagehide` 时主动停止 StatusBus。
    -   清除 WebSocket 重连定时器，禁止页面离开后继续自动重连。
    -   页面通过 BFCache 恢复时（`pageshow` 且
        `event.persisted === true`），重新启动 StatusBus。
    -   统一管理 `/ws/status` WebSocket 的关闭与恢复，避免浏览器进入
        BFCache 时被动终止仍然打开的连接。
-   `local-library-albums.js`
    -   完善 PlayBar Driver 的 BFCache 生命周期管理。
    -   页面离开时停止 PlayBar Driver。
    -   页面从 BFCache 恢复时重新启动 PlayBar Driver。
    -   保留原有页面初始化及事件绑定逻辑，避免重复初始化。
-   `locallibrary.js`
    -   完善 Local Library 页面资源的 BFCache 生命周期管理。
    -   页面离开时清理扫描状态轮询、取消历史请求并停止 PlayBar Driver。
    -   页面从 BFCache 恢复时重新启动 PlayBar Driver。
    -   如果 Local Library 扫描任务仍在进行，恢复扫描状态轮询。

#### 影响范围

-   统一管理 HQPA 前端共享的 HQPlayer Status WebSocket 生命周期。
-   改善浏览器 Back / Forward 导航后的 WebSocket 连接恢复。
-   避免页面进入 BFCache 时因未主动关闭 WebSocket
    而产生浏览器强制终止连接的情况。
-   恢复 Local Library Albums 页面返回后的 PlayBar 状态订阅。
-   恢复 Local Library 页面返回后的扫描状态更新。
-   保留各页面原有 Driver、业务逻辑及数据订阅职责。
-   不改变后端 API、WebSocket 接口及数据格式。
-   不改变现有 PlayBar 显示与隐藏策略。

**记录范围说明：** `jellyfin-albums.js`、`hqplayer-library-albums.js` 和
`upnpalbums.js` 原有 BFCache
生命周期逻辑正常，不作为本次新增修改文件。`roon-playing-view.js`
暂不纳入本次修复。

------------------------------------------------------------------------
## 2026-12-13

### Improved - Always Show PlayBar

**修改文件**

- `public/js/common/playbar.js`
- `public/js/common/playbar-driver.js`
- `public/index.html`
- `public/index.js`

**修改内容**

- `playbar.js`
  - 新增 `alwaysShowPlayBar` 开关变量，默认关闭。
  - 新增 `setPlaybarAlwaysShow(enabled)`，用于控制 PlayBar 是否始终显示。
  - 开启时强制显示 PlayBar，不受 HQPlayer 播放状态影响。

- `playbar-driver.js`
  - 初始化时从 `localStorage` 读取 PlayBar 显示偏好。
  - 在 StatusBus 初始化及状态处理之前应用显示设置。

- `public/index.html`
  - UI Layout 设置窗口新增 **Always Show PlayBar** 开关。

- `public/index.js`
  - 实现开关状态初始化及事件绑定。
  - 使用 `localStorage` 保存用户设置。
  - 切换开关时立即调用 `setPlaybarAlwaysShow()` 更新显示策略。

**影响范围**

- 开启时，无论 HQPlayer 处于 Playing、Paused、Stopped 或其他状态，PlayBar 始终显示。
- 关闭时，完全保持原有 PlayBar 显示 / 隐藏逻辑。
- 用户设置在页面刷新后保留。
- 默认关闭，不影响现有用户的 PlayBar 显示行为。

### Improved - UPnP Device Discovery

**修改文件**

- `upnp-server.js`
- `public/upnpserver.html`
- `public/upnpserver.js`

**修改内容**

- 合并新发现的设备与已有设备记录，避免扫描失败时清空设备缓存。
- 新增 `lastSeenAt`，记录设备最近一次成功发现的时间。
- UPnP Media Servers 页面增加 **Last seen**，显示设备最近发现时间。
- 完善 SSDP Client 生命周期管理，显式等待 `client.start()` 和 `client.stop()` 完成。
- 增加 SSDP 内部警告及错误日志，便于诊断设备发现失败、组播发送失败和网络接口异常。
- 改进 Discovery 异常处理，避免异步启动及关闭过程中的错误被忽略。
- 将 SSDP Discovery 等待时间从 5000ms 调整为 8000ms。

**影响范围**

- 提高 UPnP 设备发现及设备缓存的可靠性。
- 保留暂时无法发现的历史设备记录。
- 增强 SSDP 故障诊断能力。
- 不改变现有 UPnP 三层架构、设备发现搜索类型及 API 接口。

## 2026-12-08

### Fixed - Duplicate TrackPath

#### 问题描述

HQPA 在构建 HQPlayer Library 缓存时，对 TrackPath 的唯一性检查过于严格。

检测到重复路径时直接抛出异常，导致整个 HQPlayer Library 加载失败。

此外，路径规范化时将 Windows 和 UNC 路径强制转换为小写，
可能导致原本不同的路径产生索引冲突。

#### 修改文件

- `hqp-library.js`

#### 修改内容

- `buildCache()`
  - 重复 TrackPath 不再抛出异常，改为输出 Warning。
  - 保留全部专辑及曲目记录。
  - `trackByPath` 索引仅保留首次出现的记录。

- `normalizePath()`
  - 取消 Windows 和 UNC 路径的强制小写转换。
  - 保留原始路径大小写。
  - 其他路径处理逻辑保持不变。

#### 影响范围

- 重复 TrackPath 不再导致整个媒体库加载失败。
- 专辑、曲目及播放列表的数据结构保持不变。
- 路径反查采用区分大小写的精确匹配。
- 重复路径反查返回首次建立索引的曲目记录。
- 无需修改 API 接口及前端页面。

### Fixed - Empty HQPlayer Library

#### 问题描述

HQPlayer Library 为空时，LibraryGet 被解析为空字符串，
导致 HQPA 初始化媒体库失败，提示 Invalid LibraryGet response。

#### 修改文件

- `hqp-library.js`

#### 修改内容

- `requireResult()`
  - 将空 LibraryGet 响应转换为 `{ LibraryDirectory: [] }`。
  - 其他响应校验逻辑保持不变。

#### 影响范围

- 空媒体库可以正常加载，状态为 ready。
- 不影响非空媒体库及其他 HQPA 功能。
- 无需修改 API 接口及前端页面。