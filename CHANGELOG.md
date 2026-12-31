# Changelog

## 2026-12-31

### Improved - Filter / Oversampling Advisor Internationalization

**Modified Files**

- `public/filter-advisor.js`
- `en.json`
- `zh-CN.json`

**Changes**

- Added English and Simplified Chinese localization support.
- Localized titles, parameter labels, criteria options, action buttons, and status messages.
- Preserved existing recommendation and parameter application logic.

### Added - Filter / Oversampling Advisor

**Modified Files**

- `public/playing.html`
- `public/playing.js`
- `public/playing-view.js`
- `public/filter-advisor.js`
- `public/kb/filters-genres.json`
- `public/kb/oversampling-genres.json`

**Changes**

- Added Filter / Oversampling Advisor to the Playing page.
- Added a clickable DSP processing badge with a magic wand icon as the Advisor entry point.
- Added current track metadata, album artwork, and source/output audio parameters.
- Automatically detects PCM / SDM output mode and selects the corresponding genre knowledge base.
- Automatically determines the active 1x / Nx filter category based on the source sample rate.
- Added five configurable recommendation criteria: Genre, Ratio, Apod, Special Focus, and Quality.
- Added multilingual genre recognition and automatic criteria initialization based on current playback information.
- Added filter recommendations based on HQPlayer filter characteristics and genre knowledge bases.
- Added quality ratings, recommendation sorting, result limits, and single-selection support.
- Supports applying the selected filter to the current 1x / Nx category or both categories.
- Optimized typography, card spacing, and responsive Modal layout for desktop and tablet devices.
- Supports both light and dark themes.

------------------------------------------------------------------------

## 2026-12-30

### Improved - Music File Explorer Folder Actions

**Modified Files**

- `public/js/fileexplorer/explorer-browser.js`
- `public/js/fileexplorer/audiofile-list.js`
- `public/css/fileexplorer.css`

**Changes**

- Moved the Folder Actions menu from the Audio Files header to the right side of the Breadcrumb navigation bar.
- Extracted Folder Actions menu creation into an independent `createFolderActionsMenu()` function.
- Updated Folder Actions menu visibility based on the current directory and its contents.
- Preserved existing Folder operations and event handling for HQPlayer playback, adding folder files to HQPlayer, and adding folder files to Playlist File.
- Preserved existing Audio Files selection, batch actions, and individual track menus.

------------------------------------------------------------------------

## 2026-12-28

### Improved - Music File Explorer Cover Artwork

- Added Folder Cover and Playlist Mini Cover Stack.
- Added lazy loading, concurrency control, and request cancellation.
- Retained default icons when artwork is unavailable.
- Folder Cover uses standalone image files only.

Modified files:

- `public/js/fileexplorer/explorer-browser.js`
- `public/css/fileexplorer.css`

### Improved - Music File Explorer

- Redesigned the local music file explorer with a modular component architecture.
- Unified roots, folders, and playlist files as navigation nodes, treating playlist files as virtual folders.
- Added resizable split panes on desktop and tab-based navigation on mobile.
- Introduced adaptive pane layouts based on directory contents.
- Added audio file multi-selection and batch operations for adding files to HQPlayer or playlist files.
- Integrated Audio File Details into the Audio Files pane with comprehensive audio metadata.
- Improved folder and audio file action menus.
- Retained reverse navigation from the Playing page to the corresponding audio file.
- Added Folder Cover previews and Mini Cover Stack for playlist file nodes.
- Added artwork lazy loading, concurrency control, and request cancellation.
- Retained default icons when artwork is unavailable.
- Folder Cover uses standalone image files without extracting embedded audio artwork.

### Improved - Playlist File Details

- Redesigned the playlist details view with a unified Summary Card and stacked cover artwork.
- Displayed total, available, and missing track counts.
- Introduced status icons to indicate audio file availability.
- Supported track multi-selection, batch addition to HQPlayer, and batch removal.
- Added drag-and-drop reordering with immediate saving after reordering or removal.

### Improved - Playlist Manager

- Rebuilt Playlist Manager using the new shared File Explorer components.
- Retained the dedicated PlaylistFiles directory management mechanism.
- Supported Mini Cover Stack with artwork deduplication, caching, and lazy loading.
- Retained the previous Playlist Manager as V1.

### Improved - Playlist File Picker

- Added Mini Cover Stack using the shared artwork loading module.
- Added a subtitle indicating the supported PlaylistFiles directory.
- Added internationalization support for Playlist File Picker and Playlist Import Picker.
- Reused existing translation keys wherever possible to reduce duplication.

### Refactored - Shared Components

- Introduced a dedicated fileexplorer component directory.
- Modularized Explorer API, navigation, audio file lists, selection controls, and file details.
- Extracted File Explorer styles into a dedicated CSS file.
- Improved component reusability across Music File Explorer, Playlist Manager, and Audio File Picker.

### Main Files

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

**Modified Files**

- `public/localexplorer.html`
- `public/explorer-audiofiles.js`
- `public/explorer-details.js`

**Changes**

- Updated the Audio Files List header layout, placing the page title and Back button on the same row.
- Moved the Add to HQPlayer and Add to Playlist File batch action buttons into the Summary section.
- Dynamically show or hide batch action buttons based on the current selection state.
- Added a `chevron-right` icon to the Audio Files statistics card to indicate that it is clickable and opens the Audio Files List.
- Updated the Audio Files statistics card to a two-column layout, with the icon, title, and count on the left and the navigation arrow on the right.
- Increased the arrow size and vertically centered it within the card.
- Preserved the original layout of the Folders and Playlists statistics cards and existing functionality.

### Improved - Queue Track Interaction

**Modified Files**

- `public/queue-view.js`

**Changes**

- Added click-to-play support for individual Queue tracks.
- Clicking a track other than the currently playing track starts playback.
- Added a pointer cursor to indicate clickable tracks.
- Clicking the currently playing track does not trigger playback.
- Preserved existing track menu actions.

### Added - Add to Playlist File

**Modified Files**

- `public/playing.html`
- `public/playing.js`

**Changes**

- Added **Add to Playlist File** to the track actions menu on the Playing page.
- Users can append the currently playing local track to an existing or newly created playlist file.
- The menu item is available only for local audio files.
- Uses the current track's file path directly without requiring HQPA to access the audio file, supporting deployments where HQPlayer and HQPA run on separate machines.

------------------------------------------------------------------------

## 2026-12-23

### Added - XML Command Reference

**Modified Files**
- `public/hqplayer-api.html`
- `public/hqplayer-api.js`
- `public/hqpxml-doc.js`

**Changes**
- Integrated XML Command Reference into the HQPlayer XML API page.
- Added separate XML API and Command Reference tabs.
- Added category navigation for browsing XML commands.
- Reused existing command descriptions, verification status and XML examples.
- Preserved existing Query and Execute functionality.

### Fixed - Junk Filter Display in Playing

**Modified Files**
- `public/playing-view.js`
- `public/playing-detailpanel.js`

**Changes**
- Fixed incorrect Junk Filter name mapping.
- Changed the matching field from `value` to `index` to correctly display the active Junk Filter name.

### Improved - Volume Warning Indicator

**Files changed**

- `public/css/range.css`
- `public/playing-view.js`
- `public/js/common/playbar.js`

**Changes**

- Added a Warning indicator when the volume exceeds **-3.0 dB**.
- Changed the range progress bar, slider thumb, and volume value to the Warning color.
- Applied consistent volume warning behavior to the Playing page and global PlayBar.
- Updated the warning color in real time while adjusting the volume slider.
- Automatically restored the normal color when the volume returns to -3.0 dB or below.
- Preserved existing volume control, Seek, and shared Range functionality.

**Impact**

- Improved visual awareness of high volume levels.
- No changes to playback control logic or other Range controls.
- No new backend APIs or third-party dependencies.

### Improved - Queue Cover Display

**Files changed**

- `public/queue.js`
- `public/queue-view.js`
- `public/playing-queue.js`

**Changes**

- Replaced the Queue Cover checkbox with a three-state button:
  - **No Cover** – hides track artwork.
  - **HQP Cover** – displays artwork provided by HQPlayer.
  - **Local Cover** – retrieves artwork from local audio files.
- Added local artwork retrieval using Metacover → Foldercover → Placeholder.
- Local Cover is available only for local file URIs and paths. Network streams are excluded.
- Added persistent cover mode preferences using `localStorage`.
- Applied the same cover selection behavior to the standalone Queue page and Playing Queue Offcanvas.
- Added a bordered button style with an icon and label for each cover mode.

**Impact**

- Provides consistent Queue artwork display options across HQPA.
- Existing Queue playback, track management and transport logic remain unchanged.
- No new backend APIs or third-party dependencies.

------------------------------------------------------------------------

## 2026-12-22

### Added - Support the Project

**Files changed**

- `public/about.html`
- `public/aliplay/en.jpg` (new)
- `public/aliplay/zh-CN.jpg` (new)

**Changes**

- Added a **Support the Project · 支持项目** section to the About page, collapsed by default.
- Expanding the section displays bilingual support information and English and Chinese Alipay payment QR codes.
- Displays the same bilingual content in all language environments. QR codes are served as local static assets without requiring access to an external website.

**Impact**

- Donations are entirely voluntary, with no fixed amount, and do not affect any software functionality.
- Existing About page product information loading logic remains unchanged.
- No new backend APIs or third-party dependencies.

### Improved - Playlist Cover Stack and Loading Performance

**Files changed**

- `public/playlistfile-browser.js`
- `public/playlistfile-details.js`
- `public/js/common/playlist-cover.js` (new)
- `public/css/wmp-cover-stack.css`

**Changes**

- Extracted playlist artwork retrieval, hash-based deduplication, caching and concurrency management into a shared module.
- Playlist Summary now renders artwork progressively, displaying up to eight distinct covers.
- Added a Mini Cover Stack to the Playlist File Browser, displaying up to five distinct covers and scanning the first 16 available tracks.
- Added two-level in-memory artwork caching with LRU eviction.
- Supports viewport-based lazy loading, global concurrency limits and cancellation of stale requests.
- The Browser uses incremental rendering to reuse unchanged playlist rows and covers.
- After saving a playlist, only the corresponding Browser cover is refreshed.

**Impact**

- Improves playlist artwork loading and list refresh performance.
- Reduces redundant artwork requests, image decoding and DOM reconstruction.
- Preserves existing playlist management and playback control logic.
- No new backend APIs or third-party dependencies.

### Improved - Playing Cover Source Selection

**Files changed**

- `public/playing.html`
- `public/playing-view.js`
- `public/js/common/playing-driver.js`
- `public/i18n/en.json`
- `public/i18n/zh-CN.json`

**Changes**

- Added the **Prefer Local Cover** switch to Display Settings on the Playing page, disabled by default.
- When disabled, the existing HQPlayer Cover retrieval logic is preserved.
- When enabled, local file artwork is retrieved in the following order: Metacover → Foldercover → Placeholder Icon.
- Reuses existing local artwork APIs with path conversion, image validation and protection against stale requests.
- Saves the preference in `localStorage` and refreshes the cover immediately when the switch is toggled.
- Supports English and Simplified Chinese localization.

**Impact**

- Affects only local file artwork retrieval on the Playing page.
- Non-local URIs and Roon Web Display retain their existing behavior.
- PlayBar always uses HQPlayer Cover.
- No new backend APIs or third-party dependencies.

------------------------------------------------------------------------

## 2026-12-19

### Known Issue - MinimServer AlbumArtist Search

**Issue description**

When searching with MinimServer on the UPnP Browse page, an AlbumArtist search without an `upnp:class` restriction may trigger an internal MinimServer exception.

**Steps to reproduce**

- Result type: All
- Search field: AlbumArtist
- Match type: Contains
- Search text: `swift`

**Error messages**

- UPnP: `SOAP fault (501): Action Search failed`
- MinimServer: `Internal error: no display name for artwork fileTag 8`

**Verification results**

- UPnP Albums: works normally.
- UPnP Browse → Albums: works normally.
- UPnP Browse → Tracks: works normally.
- UPnP Browse → All: fails.

**Resolution notes**

- Based on the internal MinimServer error log and reproduction results, this is provisionally identified as a bug in MinimServer itself.
- Workaround: restrict the search result type to Albums or Tracks.
- Unrelated to HQPA internationalization.
- HQPA's existing UPnP search logic remains unchanged for now.

### Added - Internationalization (i18n) Support

**Files changed**

- `server.js`
- `i18n-api.js`
- `public/js/common/i18n.js`
- `public/i18n/en.json`
- `public/i18n/zh-CN.json`
- HTML, JavaScript and frontend components for the relevant pages.

**Changes**

- Added frontend and backend internationalization infrastructure supporting hierarchical JSON language dictionaries.
- Includes built-in English (`en`) and Simplified Chinese (`zh-CN`).
- Supports user-defined language packs in an external `i18n/` directory.
- Added the `/api/i18n/languages` and `/api/i18n/:locale` endpoints.
- Validates language codes and prevents external language packs from overriding built-in languages.
- Supports static and dynamic text translation, persistent language preferences and English fallback.
- Renamed UI Layout to UI Settings and added a language selector.
- Internationalized page titles, subtitles, menus, buttons, tooltips, dialogs, status messages, error messages and accessibility labels.
- Ensures that language packs are loaded before initializing the relevant pages and dynamic views.
- Preserves technical audio terminology, meter labels, units of measurement, device names and original media metadata.

**Internationalized pages and modules**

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

**Current progress**

- Internationalization code changes have been completed for all major functional pages.
- English and Simplified Chinese language packs cover the pages listed above.
- Shared-component internationalization and overall testing are in progress.

**Remaining work**

- PlayBar internationalization.
- Internationalization of Queue Actions and other shared action components.
- Comprehensive review of shared dialogs, toasts, menus and interaction messages.
- Check English and Simplified Chinese language packs for key consistency and completeness.
- Check for remaining hard-coded UI text.
- Test English and Simplified Chinese display and interactions across all pages.
- Test custom language packs and English fallback.
- Perform overall regression testing of internationalization.

**Impact**

- Custom language packs do not require recompiling or restarting HQPA.
- Existing music browsing, search, playback control and queue management logic remains unchanged.
- Audio analysis, meter rendering algorithms and real-time data subscription mechanisms remain unchanged.
- Existing application APIs, WebSocket endpoints and data formats remain unchanged.
- No new third-party dependencies.

------------------------------------------------------------------------

## 2026-12-18

### Improved - Playlist Cover Display

**Files changed**

- `public/playlistfile-details.js`
- `public/css/wmp-cover-stack.css`
- `public/localexplorer.html`
- `public/playlistmanager.html`

**Changes**

- Added a WMP Cover Stack artwork display to Playlist Summary.
- Reuses `/api/local-explorer/metacover` to retrieve embedded artwork.
- Added the `MAX_PLAYLIST_COVERS` constant, allowing up to eight covers by default.
- Deduplicates images by content hash so that identical covers are displayed only once.
- Uses pure JavaScript hashing instead of the Web Crypto API to remain compatible with local network access over HTTP.
- Hides failed artwork loads and rearranges the remaining covers; displays the default playlist icon if all artwork fails to load.
- Improved the Summary layout: the playlist file path occupies its own row, the cover and file information are placed side by side, and action buttons occupy a separate row.
- Added a dedicated `wmp-cover-stack.css` stylesheet, reusing the earlier WMP Cover Stack design for stacking, rotation, layering and fade-in animations.

**Impact**

- Local Files Explorer and Local Playlist Manager share the same playlist artwork display logic.
- Supports desktop, Android and iOS browsers.
- Playlist file formats, data structures and playback control logic remain unchanged.
- No new backend APIs.

------------------------------------------------------------------------

## 2026-12-15

### Fixed - WebSocket Connection and BFCache Recovery

**Issue description**

When navigating HQPA pages using browser Back / Forward navigation, some pages enter the Back-Forward Cache (BFCache), and the browser may terminate existing WebSocket connections.

Possible symptoms include:

- The browser reports `Page entered Back-Forward Cache`.
- The HQPlayer Status WebSocket (`/ws/status`) is terminated.
- PlayBar status subscriptions fail to recover correctly after returning from BFCache.
- Local Library scan status polling fails to resume after the page is restored.

**Files changed**

- `public/js/websocket/status-bus.js`
- `public/local-library-albums.js`
- `public/locallibrary.js`

**Changes**

- `status-bus.js`
  - Added centralized page lifecycle management.
  - Proactively stops StatusBus when the page fires `pagehide`.
  - Clears WebSocket reconnection timers to prevent automatic reconnection after leaving the page.
  - Restarts StatusBus when the page is restored from BFCache (`pageshow` with `event.persisted === true`).
  - Centralizes the closing and recovery of the `/ws/status` WebSocket to avoid the browser forcibly terminating a still-open connection when entering BFCache.

- `local-library-albums.js`
  - Improved BFCache lifecycle management for the PlayBar Driver.
  - Stops PlayBar Driver when leaving the page.
  - Restarts PlayBar Driver when the page is restored from BFCache.
  - Preserves existing page initialization and event binding logic to avoid duplicate initialization.

- `locallibrary.js`
  - Improved BFCache lifecycle management for Local Library page resources.
  - Clears scan status polling, cancels legacy requests and stops PlayBar Driver when leaving the page.
  - Restarts PlayBar Driver when the page is restored from BFCache.
  - Resumes scan status polling if a Local Library scan is still in progress.

**Impact**

- Centralizes lifecycle management for the HQPlayer Status WebSocket shared by HQPA frontend pages.
- Improves WebSocket recovery after browser Back / Forward navigation.
- Avoids forced WebSocket termination on entering BFCache by proactively closing the connection.
- Restores PlayBar status subscriptions after returning to Local Library Albums.
- Restores scan status updates after returning to Local Library.
- Preserves each page's existing drivers, application logic and data subscription responsibilities.
- Backend APIs, WebSocket endpoints and data formats remain unchanged.
- Existing PlayBar visibility behavior remains unchanged.

**Scope notes**

The existing BFCache lifecycle logic in `jellyfin-albums.js`, `hqplayer-library-albums.js` and `upnpalbums.js` works normally, so these files are not included in this change. `roon-playing-view.js` is not included in this fix for now.

------------------------------------------------------------------------

## 2026-12-13

### Improved - Always Show PlayBar

**Files changed**

- `public/js/common/playbar.js`
- `public/js/common/playbar-driver.js`
- `public/index.html`
- `public/index.js`

**Changes**

- `playbar.js`
  - Added the `alwaysShowPlayBar` flag, disabled by default.
  - Added `setPlaybarAlwaysShow(enabled)` to control whether PlayBar is always visible.
  - When enabled, PlayBar is always visible regardless of HQPlayer playback status.

- `playbar-driver.js`
  - Reads the PlayBar visibility preference from `localStorage` during initialization.
  - Applies the visibility setting before StatusBus initialization and status processing.

- `public/index.html`
  - Added an **Always Show PlayBar** switch to the UI Layout settings dialog.

- `public/index.js`
  - Implemented switch state initialization and event binding.
  - Saves the user preference in `localStorage`.
  - Calls `setPlaybarAlwaysShow()` immediately when the switch is toggled to update the visibility policy.

**Impact**

- When enabled, PlayBar remains visible whether HQPlayer is Playing, Paused, Stopped or in another state.
- When disabled, the original PlayBar visibility logic is fully preserved.
- The user preference is retained after page refreshes.
- Disabled by default, so existing users' PlayBar visibility behavior is unaffected.

### Improved - UPnP Device Discovery

**Files changed**

- `upnp-server.js`
- `public/upnpserver.html`
- `public/upnpserver.js`

**Changes**

- Merges newly discovered devices with existing device records to avoid clearing the device cache when a scan fails.
- Added `lastSeenAt` to record the last successful discovery time of each device.
- The UPnP Media Servers page now includes **Last seen**, showing the most recent device discovery time.
- Improved SSDP Client lifecycle management by explicitly awaiting `client.start()` and `client.stop()`.
- Added internal SSDP warning and error logs to help diagnose discovery failures, multicast transmission failures and network interface errors.
- Improved discovery exception handling to avoid ignoring errors during asynchronous startup and shutdown.
- Increased the SSDP discovery timeout from 5000ms to 8000ms.

**Impact**

- Improves the reliability of UPnP device discovery and device caching.
- Retains historical records for devices that are temporarily unavailable.
- Enhances SSDP troubleshooting capabilities.
- Existing three-layer UPnP architecture, device discovery search types and API interfaces remain unchanged.

------------------------------------------------------------------------

## 2026-12-08

### Fixed - Duplicate TrackPath

**Issue description**

HQPA applied an overly strict TrackPath uniqueness check when building the HQPlayer Library cache.

Duplicate paths caused an exception to be thrown, preventing the entire HQPlayer Library from loading.

In addition, Windows and UNC paths were forcibly converted to lowercase during normalization, which could cause index collisions between originally distinct paths.

**Files changed**

- `hqp-library.js`

**Changes**

- `buildCache()`
  - Duplicate TrackPath values now generate a warning instead of throwing an exception.
  - Retains all album and track records.
  - The `trackByPath` index retains only the first occurrence.

- `normalizePath()`
  - Removed forced lowercase conversion for Windows and UNC paths.
  - Preserves the original path case.
  - Other path handling logic remains unchanged.

**Impact**

- Duplicate TrackPath values no longer prevent the entire library from loading.
- Album, track and playlist data structures remain unchanged.
- Reverse path lookups use exact, case-sensitive matching.
- Reverse lookups for duplicate paths return the first indexed record.
- No changes to APIs or frontend pages are required.

### Fixed - Empty HQPlayer Library

**Issue description**

When the HQPlayer Library was empty, LibraryGet was parsed as an empty string, causing HQPA library initialization to fail with an Invalid LibraryGet response message.

**Files changed**

- `hqp-library.js`

**Changes**

- `requireResult()`
  - Converts an empty LibraryGet response to `{ LibraryDirectory: [] }`.
  - Other response validation logic remains unchanged.

**Impact**

- Empty libraries load normally and reach the ready state.
- Non-empty libraries and other HQPA functionality are unaffected.
- No changes to APIs or frontend pages are required.
