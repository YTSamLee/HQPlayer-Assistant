# Changelog


## 2026-12-31

### Improved - Filter / Oversampling Advisor Internationalization

**修改文件**

- `public/filter-advisor.js`
- `en.json`
- `zh-CN.json`

**更新内容**

- 新增英文及简体中文国际化支持。
- 支持标题、参数标签、筛选选项、操作按钮及提示信息的国际化。
- 保留现有推荐及参数应用逻辑。


### Added - Filter / Oversampling Advisor（滤波器与过采样推荐）

**修改文件**

- `public/playing.html`
- `public/playing.js`
- `public/playing-view.js`
- `public/filter-advisor.js`
- `public/kb/filters-genres.json`
- `public/kb/oversampling-genres.json`

**更新内容**

- Playing 页面新增 Filter / Oversampling Advisor 功能。
- 在 DSP 处理参数标签中增加魔法棒图标，作为 Advisor 功能入口。
- 显示当前播放曲目的元数据、专辑封面及输入/输出音频参数。
- 自动识别 PCM / SDM 输出模式，并加载对应的音乐流派知识库。
- 根据音源输入采样率自动判断当前使用的 1x / Nx 滤波器类别。
- 支持 Genre、Ratio、Apod、Special Focus 和 Quality 五项推荐条件，各项条件均可独立调整或关闭。
- 支持多语言音乐流派识别，并根据当前播放信息自动初始化推荐条件。
- 结合 HQPlayer 滤波器特性与音乐流派知识库生成推荐结果。
- 支持星级评价、推荐排序、结果数量限制及单选操作。
- 支持将选中的滤波器直接应用到 HQPlayer，可应用于当前 1x / Nx 类别或同时应用于两者。
- 优化字体大小、卡片间距及弹窗布局，适配桌面和平板设备。
- 支持浅色与深色主题。

------------------------------------------------------------------------

## 2026-12-30

### Improved - Music File Explorer Folder Actions

**修改文件**

- `public/js/fileexplorer/explorer-browser.js`
- `public/js/fileexplorer/audiofile-list.js`
- `public/css/fileexplorer.css`

**修改内容**

- 将 Folder 操作三点菜单从 Audio Files 标题栏移动至 Breadcrumb 导航栏最右侧。
- 将 Folder Actions 菜单创建逻辑抽取为独立的 `createFolderActionsMenu()` 函数。
- 根据当前目录及其内容动态控制 Folder Actions 菜单的显示与隐藏。
- 保留原有 Folder 操作及事件处理逻辑，包括播放文件夹、添加文件夹音乐文件到 HQPlayer、添加文件夹音乐文件到 Playlist File。
- 保留 Audio Files 原有的文件选择、批量操作及单曲三点菜单功能。

------------------------------------------------------------------------

## 2026-12-28

### 改进 - 音乐文件浏览器封面显示

- 增加 Folder Cover 和 Playlist Mini Cover Stack。
- 支持懒加载、并发控制及请求取消。
- 无可用封面时保留默认图标。
- Folder Cover 仅使用独立图片文件。

修改文件：

- `public/js/fileexplorer/explorer-browser.js`
- `public/css/fileexplorer.css`

### 改进 - 音乐文件浏览器

- 采用模块化组件架构重构本地音乐文件浏览器。
- 将根目录、文件夹和播放列表文件统一为导航节点，播放列表文件作为虚拟目录处理。
- Desktop 支持拖动调整左右栏宽度，Mobile 支持 Tab 导航切换。
- 根据目录内容自动调整面板布局。
- 支持音频文件多选，以及批量添加到 HQPlayer 或播放列表文件。
- 在 Audio Files 面板内集成 Audio File Details，展示完整音频元数据。
- 完善文件夹及音频文件的操作菜单。
- 保留从 Playing 页面反向定位对应音频文件的功能。
- 为文件夹和播放列表文件节点增加 Folder Cover 和 Mini Cover Stack。
- 支持封面懒加载、并发控制及请求取消。
- 无可用封面时保留默认图标。
- Folder Cover 仅使用独立图片文件，不提取音频文件内嵌封面。

### 改进 - 播放列表文件详情

- 重构播放列表详情界面，统一 Summary Card 和堆叠封面样式。
- 显示曲目总数、有效曲目数及缺失曲目数。
- 使用状态图标标识音频文件的有效性。
- 支持曲目多选、批量添加到 HQPlayer 和批量移除。
- 支持拖动排序，排序及移除操作后立即保存。

### 改进 - 播放列表管理器

- 基于新版 File Explorer 公共组件重构 Playlist Manager。
- 保留专用 PlaylistFiles 目录管理机制。
- 支持 Mini Cover Stack、封面去重、缓存及懒加载。
- 将旧版 Playlist Manager 保留为 V1。

### 改进 - 播放列表文件选择器

- 复用公共封面加载模块，增加 Mini Cover Stack 支持。
- 在副标题中增加 PlaylistFiles 目录支持范围说明。
- 为 Playlist File Picker 和 Playlist Import Picker 增加国际化支持。
- 尽可能复用已有语言字段，减少重复定义。

### 重构 - 公共组件

- 新增独立的 fileexplorer 公共组件目录。
- 将 Explorer API、导航、音频文件列表、多选控制及文件详情进行模块化。
- 将 File Explorer 专用样式分离至独立 CSS 文件。
- 提高 Music File Explorer、Playlist Manager 和 Audio File Picker 之间的组件复用程度。

### 主要涉及文件

- `public/js/fileexplorer/explorer-api.js`
- `public/js/fileexplorer/explorer-browser.js`
- `public/js/fileexplorer/explorer-navigation.js`
- `public/js/fileexplorer/audiofile-list.js`
- `public/js/fileexplorer/audiofile-details.js`
- `public/js/fileexplorer/playlistfile-details.js`
- `public/js/fileexplorer/selection-controller.js`
- `public/js/common/playlistfile-picker.js`
- `public/js/common/playlist-import-picker.js`
- `public/css/fileexplorer.css`
- `public/playlistmanager.html`
- `public/playlistmanager.js`
- `public/playlistfile-browser.js`
- `en.json`
- `zh-CN.json`

------------------------------------------------------------------------

## 2026-12-25

### Improved - Local Explorer Audio Files

**修改文件**

- `public/localexplorer.html`
- `public/explorer-audiofiles.js`
- `public/explorer-details.js`

**修改内容**

- 调整 Audio Files List 页面布局，将 Audio Files 标题与返回按钮放在同一行。
- 将 Add to HQPlayer 和 Add to Playlist File 两个批量操作按钮移至 Summary 区域。
- 根据曲目选择状态动态显示或隐藏批量操作按钮。
- Audio Files 统计卡片增加右侧 `chevron-right` 箭头，提示卡片可点击进入 Audio Files List。
- 调整 Audio Files 统计卡片为左右两列布局，左侧显示图标、标题和数量，右侧显示箭头。
- 箭头采用较大尺寸并垂直居中。
- 保持 Folders 和 Playlists 统计卡片原有布局及其他操作逻辑不变。

### Improved - Queue 单行曲目交互

**修改文件**

- `public/queue-view.js`

**修改内容**

- 新增 Queue 单行曲目点击播放功能。
- 点击非当前播放曲目，自动播放对应曲目。
- 非当前播放曲目增加 Pointer 光标，提示可点击。
- 点击当前播放曲目不触发播放。
- 保留原有曲目菜单操作。

### Added - Add to Playlist File

**修改文件**

- `public/playing.html`
- `public/playing.js`

**修改内容**

- Playing 页面曲目操作菜单新增 **Add to Playlist File**。
- 支持将当前播放的本地曲目追加到已有或新建的播放列表文件。
- 仅在当前音源为本地文件时显示该菜单项。
- 直接使用当前曲目的文件路径，无需检查 HQPA 本地文件访问权限，支持 HQPlayer 与 HQPA 异机部署。

------------------------------------------------------------------------

## 2026-12-23

### Added - 集成 XML Command Reference

**修改文件**
- `public/hqplayer-api.html`
- `public/hqplayer-api.js`
- `public/hqpxml-doc.js`

**修改内容**
- 将 XML Command Reference 集成到 HQPlayer XML API 页面。
- 新增 XML API 和 Command Reference 两个独立 Tab。
- 新增 XML 命令分类导航。
- 复用现有命令说明、验证状态及 XML 示例。
- 保留原有 Query 和 Execute 功能。

### Fixed - Playing 页面 Junk Filter 显示错误

**修改文件**
- `public/playing-view.js`
- `public/playing-detailpanel.js`

**修改内容**
- 修复 Junk Filter 名称映射错误。
- 将匹配字段由 `value` 改为 `index`，确保正确显示当前滤波器名称。

### Improved - Volume Warning Indicator

**修改文件**

- `public/css/range.css`
- `public/playing-view.js`
- `public/js/common/playbar.js`

**修改内容**

- 音量高于 **-3.0 dB** 时，自动启用 Warning 黄色提示。
- 音量滑杆进度条、滑块圆点及音量数值同步切换为 Warning 颜色。
- Playing 页面和全局 PlayBar 采用统一的音量警告阈值。
- 用户拖动滑块时实时更新颜色，无需等待 HQPlayer 状态刷新。
- 音量降至 -3.0 dB 或以下时，自动恢复正常颜色。
- 保持原有音量控制、Seek 和 Range 公共逻辑不变。

**影响**

- 提高高音量状态的可视辨识度。
- 不影响其他 Range 控件及播放控制逻辑。
- 无新增后端 API 或第三方依赖。

### Improved - Queue 封面显示

**修改文件**

- `public/queue.js`
- `public/queue-view.js`
- `public/playing-queue.js`

**修改内容**

- 将 Queue 原有的 Cover 复选框改为三状态切换按钮：
  - **No Cover** – 不显示曲目封面。
  - **HQP Cover** – 显示 HQPlayer 提供的封面。
  - **Local Cover** – 获取本地音频文件封面。
- Local Cover 使用 Metacover → Foldercover → Placeholder 的获取顺序。
- Local Cover 仅适用于本地文件 URI 和路径，不处理网络流媒体。
- 使用 `localStorage` 保存封面模式偏好。
- 独立 Queue 页面与 Playing Queue Offcanvas 采用统一的封面选择方式。
- 为三状态按钮增加图标、文字标签及边框样式。

**影响**

- 为 Queue 提供三种封面显示模式。
- 保持 Queue 原有播放控制、曲目管理及 Transport 逻辑不变。
- 无新增后端 API 或第三方依赖。

------------------------------------------------------------------------

## 2026-12-22

### Added - Support the Project

**修改文件**

- `public/about.html`
- `public/aliplay/en.jpg`（新增）
- `public/aliplay/zh-CN.jpg`（新增）

**修改内容**

- About 页面新增 **Support the Project · 支持项目** 区块，默认折叠。
- 展开后显示中英文赞助说明及支付宝收款二维码。
- 所有语言环境统一显示双语内容，二维码使用本地静态资源，无需访问外部网站。

**影响范围**

- 赞助完全自愿，不设固定金额，不影响任何软件功能。
- 不修改原有 About 产品信息加载逻辑。
- 不新增后端 API 及第三方依赖。

### Improved - Playlist Cover Stack and Loading Performance

**修改文件**

- `public/playlistfile-browser.js`
- `public/playlistfile-details.js`
- `public/js/common/playlist-cover.js`（新增）
- `public/css/wmp-cover-stack.css`

**修改内容**

- 将 Playlist 封面获取、Hash 去重、缓存及并发管理抽取为公共模块。
- Playlist Summary 采用渐进式封面渲染，最多显示 8 张不同封面。
- Playlist File Browser 新增 Mini Cover Stack，最多显示 5 张不同封面，扫描前 16 首可用曲目。
- 增加两级封面内存缓存及 LRU 淘汰机制。
- 支持可视区域懒加载、全局并发控制及过期请求取消。
- Browser 采用增量渲染机制，复用未发生变化的 Playlist 行及封面。
- 保存 Playlist 后，仅刷新对应的 Browser 封面。

**影响范围**

- 提高 Playlist 封面加载及列表刷新效率。
- 减少重复封面请求、图片解码及 DOM 重建。
- 保持原有播放列表管理及播放控制逻辑。
- 不新增后端 API 及第三方依赖。

### Improved - Playing Cover Source Selection

**修改文件**

- `public/playing.html`
- `public/playing-view.js`
- `public/js/common/playing-driver.js`
- `public/i18n/en.json`
- `public/i18n/zh-CN.json`

**修改内容**

- Playing 页面 Display Settings 新增 **Prefer Local Cover** 开关，默认关闭。
- 关闭时保持原有 HQPlayer Cover 获取逻辑。
- 开启时，本地文件按 Metacover → Foldercover → Placeholder Icon 顺序获取封面。
- 复用现有本地封面 API，支持路径转换、图片校验及过期请求保护。
- 使用 `localStorage` 保存设置，切换开关后立即刷新封面。
- 支持中英文国际化。

**影响范围**

- 仅影响 Playing 页面的本地文件封面获取。
- 非本地 URI 和 Roon Web Display 保持原有逻辑。
- PlayBar 始终使用 HQPlayer Cover。
- 不新增后端 API 及第三方依赖。

------------------------------------------------------------------------

## 2026-12-19

### Known Issue - MinimServer AlbumArtist Search

**问题描述**

在 UPnP Browse 页面使用 MinimServer 搜索时，未限定 `upnp:class` 的 AlbumArtist 搜索可能触发 MinimServer 内部异常。

**复现条件**

- 结果类型：All
- 搜索字段：AlbumArtist
- 匹配方式：Contains
- 搜索内容：`swift`

**错误信息**

- UPnP：`SOAP fault (501): Action Search failed`
- MinimServer：`Internal error: no display name for artwork fileTag 8`

**验证结果**

- UPnP Albums：正常。
- UPnP Browse → Albums：正常。
- UPnP Browse → Tracks：正常。
- UPnP Browse → All：异常。

**处理说明**

- 根据 MinimServer 内部异常日志及复现结果，初步判断为 MinimServer 自身的 Bug。
- 临时解决方案：限定搜索结果类型为 Albums 或 Tracks。
- 与 HQPA 国际化无关。
- HQPA 暂不修改现有 UPnP 搜索逻辑。

### Added - Internationalization (i18n) Support

**修改文件**

- `server.js`
- `i18n-api.js`
- `public/js/common/i18n.js`
- `public/i18n/en.json`
- `public/i18n/zh-CN.json`
- 相关页面的 HTML、JavaScript 及前端组件。

**修改内容**

- 新增前后端国际化基础架构，支持层级式 JSON 语言字典。
- 内置英语（`en`）和简体中文（`zh-CN`）。
- 支持用户通过外部 `i18n/` 目录添加自定义语言包。
- 新增 `/api/i18n/languages` 和 `/api/i18n/:locale` 接口。
- 支持语言代码合法性校验，禁止外部语言包覆盖内置语言。
- 支持静态及动态文本翻译、语言偏好保存和英语回退机制。
- UI Layout 更名为 UI Settings，新增语言选择功能。
- 实现页面标题、副标题、菜单、按钮、工具提示、对话框、状态信息、错误提示及无障碍标签的国际化。
- 确保语言包加载完成后再初始化相关页面及动态视图。
- 保留音频专业术语、仪表标识、计量单位、设备名称及原始媒体元数据。

**已完成国际化的页面及模块**

- Home / UI Settings
- About
- HQPlayer Discovery
- Local Files Explorer
  - Explorer Browser
  - Audio File Details
  - Playlist File Details
- Local Playlist Manager
  - Playlist File Browser
- Local Music Library
  - Library Management
  - Albums / Album Details
- HQPlayer Library
  - Albums / Album Details
- UPnP Music
  - Media Servers
  - Browse / Search
  - Albums / Album Details
- Jellyfin Music
  - Servers / Connect
  - Albums / Album Details
  - Songs
  - Playlists / Playlist Details
- HQPlayer Spectrogram
- HQPlayer Spectrum
- HQPlayer Peak Level Bar
- HQPlayer VU Meter
- HQPlayer Input
- HQPlayer XML API
- HQPlayer Queue
- HQPlayer Playing
  - Playback Control
  - Queue
  - Display Settings
  - On-the-Fly Settings
  - Playback Details
  - Track Details
- Roon Playing
  - Core / Zone Selection
  - Playback Control
  - Queue / Roon Radio
  - Volume Control
  - Audio Processing
  - Advanced Processing & Details
  - On-the-Fly Settings
  - HQPlayer Information

**当前进度**

- 所有主要功能页面已完成国际化代码改造。
- 英语和简体中文语言包已覆盖上述页面。
- 进入公共组件国际化及整体测试阶段。

**待完成**

- PlayBar 国际化。
- Queue Actions 及其他公共操作组件的国际化。
- 公共对话框、Toast、菜单及交互提示的全面检查。
- 中英文语言包 Key 一致性及完整性检查。
- 遗漏的硬编码界面文本检查。
- 所有页面的中英文显示及交互测试。
- 自定义语言包及英语回退机制测试。
- 国际化功能的整体回归测试。

**影响范围**

- 自定义语言包无需重新编译或重启 HQPA。
- 不改变现有音乐浏览、搜索、播放控制及队列管理逻辑。
- 不改变音频分析、仪表绘制算法及实时数据订阅机制。
- 不改变现有业务 API、WebSocket 接口及数据格式。
- 不新增第三方依赖。

------------------------------------------------------------------------

## 2026-12-18

### Improved - Playlist Cover Display

**修改文件**

- `public/playlistfile-details.js`
- `public/css/wmp-cover-stack.css`
- `public/localexplorer.html`
- `public/playlistmanager.html`

**修改内容**

- Playlist Summary 新增 WMP Cover Stack 封面堆叠展示。
- 复用 `/api/local-explorer/metacover` 获取 Embedded Artwork。
- 新增 `MAX_PLAYLIST_COVERS` 常量，默认最多显示 8 张封面。
- 根据图片内容 Hash 去重，相同封面只显示一次。
- 使用纯 JavaScript Hash，避免依赖 Web Crypto API，兼容 HTTP 局域网访问。
- 封面加载失败时隐藏并重新排列剩余封面；全部失败时显示默认 Playlist 图标。
- 优化 Summary 布局：Playlist File Path 独占一行，Cover 与文件信息并排显示，操作按钮独占一行。
- 新增独立 `wmp-cover-stack.css`，复用旧版 WMP Cover Stack 的堆叠、旋转、层级及淡入动画设计。

**影响范围**

- Local Files Explorer 和 Local Playlist Manager 共用 Playlist Cover 展示逻辑。
- 支持 Desktop、Android 和 iOS 浏览器。
- 不改变 Playlist 文件格式、数据结构及播放控制逻辑。
- 不新增后端 API。

------------------------------------------------------------------------

## 2026-12-15

### Fixed - WebSocket Connection and BFCache Recovery

**问题描述**

HQPA 页面通过浏览器 Back / Forward 导航时，部分页面进入 Back-Forward Cache（BFCache）后，浏览器会终止已有的 WebSocket 连接。

可能出现以下问题：

- 浏览器提示 `Page entered Back-Forward Cache`。
- HQPlayer Status WebSocket（`/ws/status`）连接被终止。
- 从 BFCache 返回后，PlayBar 状态订阅未能正常恢复。
- Local Library 扫描状态轮询在页面恢复后无法继续。

**修改文件**

- `public/js/websocket/status-bus.js`
- `public/local-library-albums.js`
- `public/locallibrary.js`

**修改内容**

- `status-bus.js`
  - 新增统一的 Page Lifecycle 管理。
  - 页面触发 `pagehide` 时主动停止 StatusBus。
  - 清除 WebSocket 重连定时器，禁止页面离开后继续自动重连。
  - 页面通过 BFCache 恢复时（`pageshow` 且 `event.persisted === true`），重新启动 StatusBus。
  - 统一管理 `/ws/status` WebSocket 的关闭与恢复，避免浏览器进入 BFCache 时被动终止仍然打开的连接。

- `local-library-albums.js`
  - 完善 PlayBar Driver 的 BFCache 生命周期管理。
  - 页面离开时停止 PlayBar Driver。
  - 页面从 BFCache 恢复时重新启动 PlayBar Driver。
  - 保留原有页面初始化及事件绑定逻辑，避免重复初始化。

- `locallibrary.js`
  - 完善 Local Library 页面资源的 BFCache 生命周期管理。
  - 页面离开时清理扫描状态轮询、取消历史请求并停止 PlayBar Driver。
  - 页面从 BFCache 恢复时重新启动 PlayBar Driver。
  - 如果 Local Library 扫描任务仍在进行，恢复扫描状态轮询。

**影响范围**

- 统一管理 HQPA 前端共享的 HQPlayer Status WebSocket 生命周期。
- 改善浏览器 Back / Forward 导航后的 WebSocket 连接恢复。
- 避免页面进入 BFCache 时因未主动关闭 WebSocket 而产生浏览器强制终止连接的情况。
- 恢复 Local Library Albums 页面返回后的 PlayBar 状态订阅。
- 恢复 Local Library 页面返回后的扫描状态更新。
- 保留各页面原有 Driver、业务逻辑及数据订阅职责。
- 不改变后端 API、WebSocket 接口及数据格式。
- 不改变现有 PlayBar 显示与隐藏策略。

**记录范围说明**

`jellyfin-albums.js`、`hqplayer-library-albums.js` 和 `upnpalbums.js` 原有 BFCache 生命周期逻辑正常，不作为本次新增修改文件。`roon-playing-view.js` 暂不纳入本次修复。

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

------------------------------------------------------------------------

## 2026-12-08

### Fixed - Duplicate TrackPath

**问题描述**

HQPA 在构建 HQPlayer Library 缓存时，对 TrackPath 的唯一性检查过于严格。

检测到重复路径时直接抛出异常，导致整个 HQPlayer Library 加载失败。

此外，路径规范化时将 Windows 和 UNC 路径强制转换为小写，可能导致原本不同的路径产生索引冲突。

**修改文件**

- `hqp-library.js`

**修改内容**

- `buildCache()`
  - 重复 TrackPath 不再抛出异常，改为输出 Warning。
  - 保留全部专辑及曲目记录。
  - `trackByPath` 索引仅保留首次出现的记录。

- `normalizePath()`
  - 取消 Windows 和 UNC 路径的强制小写转换。
  - 保留原始路径大小写。
  - 其他路径处理逻辑保持不变。

**影响范围**

- 重复 TrackPath 不再导致整个媒体库加载失败。
- 专辑、曲目及播放列表的数据结构保持不变。
- 路径反查采用区分大小写的精确匹配。
- 重复路径反查返回首次建立索引的曲目记录。
- 无需修改 API 接口及前端页面。

### Fixed - Empty HQPlayer Library

**问题描述**

HQPlayer Library 为空时，LibraryGet 被解析为空字符串，导致 HQPA 初始化媒体库失败，提示 Invalid LibraryGet response。

**修改文件**

- `hqp-library.js`

**修改内容**

- `requireResult()`
  - 将空 LibraryGet 响应转换为 `{ LibraryDirectory: [] }`。
  - 其他响应校验逻辑保持不变。

**影响范围**

- 空媒体库可以正常加载，状态为 ready。
- 不影响非空媒体库及其他 HQPA 功能。
- 无需修改 API 接口及前端页面。
